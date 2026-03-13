#!/usr/bin/env python3
"""
BEAVRS Loading Strategy Runner
Generates MCNP inputs for 5 loading strategies x 10 cases,
runs each case 3 times (WWG -> TOTNU+wwinp -> NONU+wwinp),
parses results, and writes summary tables.

Directory structure:
  strategy_1/
    case_01/  -> case01_wwg.i, case01_totnu.i, case01_nonu.i
               -> case01_wwg.outp, case01_totnu.outp, case01_nonu.outp, wwinp
    case_02/  ...
  strategy_2/ ...
  shared/
    case_01/ ... case_04/   (shared across all strategies)
  shared_s234/
    case_05/ ... case_06/   (shared across strategies 2,3,4)

Usage:
    python run_loading_strategies.py BEAVRS_fullcore.i [--mcnp mcnp6] [--ctme 25] [--nps 3000000]
    python run_loading_strategies.py BEAVRS_fullcore.i --parse-only
    python run_loading_strategies.py BEAVRS_fullcore.i --gen-only

RUNNING WITH CTME 52 as a minimum and max NPS so run time always hits seems to work for me 
"""

import sys
import os
import re
import copy
import json
import time
import shutil
import subprocess
import argparse
from datetime import datetime
from pathlib import Path

# =============================================================================
# STRATEGY DEFINITIONS
# =============================================================================
# Each case is a dict:
#   loaded: {position: universe_override or None}
#           None = use original assembly from full core
#           string = override with this universe (e.g., PS housing universe)
#   source_positions: list of position labels where Cf-252 sources are placed
#   desc: human-readable description

PS_SOURCE = '__PS_SOURCE__'  # sentinel: use primary source assembly housing universe

# Shared cases 1-4: identical across all 5 strategies
SHARED_CASES = [
    {
        'label': 'shared_c01',
        'desc': 'PS at K15',
        'loaded': {'K15': PS_SOURCE},
        'sources': ['K15'],
    },
    {
        'label': 'shared_c02',
        'desc': 'Add J15',
        'loaded': {'K15': PS_SOURCE, 'J15': None},
        'sources': ['K15'],
    },
    {
        'label': 'shared_c03',
        'desc': 'Add H15',
        'loaded': {'K15': PS_SOURCE, 'J15': None, 'H15': None},
        'sources': ['K15'],
    },
    {
        'label': 'shared_c04',
        'desc': 'Add G15',
        'loaded': {'K15': PS_SOURCE, 'J15': None, 'H15': None, 'G15': None},
        'sources': ['K15'],
    },
]

# Shared cases 5-6 for strategies 2, 3, 4 (normal G14 and H14, K15 still present)
SHARED_S234_CASES = [
    {
        'label': 'shared_s234_c05',
        'desc': 'Add G14',
        'loaded': {'K15': PS_SOURCE, 'J15': None, 'H15': None, 'G15': None,
                   'G14': None},
        'sources': ['K15'],
    },
    {
        'label': 'shared_s234_c06',
        'desc': 'Add H14',
        'loaded': {'K15': PS_SOURCE, 'J15': None, 'H15': None, 'G15': None,
                   'G14': None, 'H14': None},
        'sources': ['K15'],
    },
]

# Strategy-specific cases (cases 5-10 for each strategy)
# Each strategy's list covers cases 5 through 10
STRATEGY_CASES = {
    1: [
        # Case 5: Source loaded at G14
        {
            'desc': 'PS at G14',
            'loaded': {'K15': PS_SOURCE, 'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE},
            'sources': ['K15', 'G14'],
        },
        # Case 6: Add H14
        {
            'desc': 'Add H14',
            'loaded': {'K15': PS_SOURCE, 'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE, 'H14': None},
            'sources': ['K15', 'G14'],
        },
        # Case 7: Move source K15 -> J14 (K15 becomes water)
        {
            'desc': 'Move PS K15 -> J14 (K15 now water)',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE, 'H14': None, 'J14': PS_SOURCE},
            'sources': ['G14', 'J14'],
        },
        # Case 8: Add G13
        {
            'desc': 'Add G13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None},
            'sources': ['G14', 'J14'],
        },
        # Case 9: Add H13
        {
            'desc': 'Add H13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None, 'H13': None},
            'sources': ['G14', 'J14'],
        },
        # Case 10: Add J13
        {
            'desc': 'Add J13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None, 'H13': None, 'J13': None},
            'sources': ['G14', 'J14'],
        },
    ],
    2: [
        # Cases 5-6 shared with S234, handled via shared_s234
        # Case 7: Move source K15 -> J14
        {
            'desc': 'Move PS K15 -> J14 (K15 now water)',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': PS_SOURCE},
            'sources': ['J14'],
        },
        # Case 8: Add G13
        {
            'desc': 'Add G13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None},
            'sources': ['J14'],
        },
        # Case 9: Add H13
        {
            'desc': 'Add H13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None, 'H13': None},
            'sources': ['J14'],
        },
        # Case 10: Add J13
        {
            'desc': 'Add J13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None, 'H13': None, 'J13': None},
            'sources': ['J14'],
        },
    ],
    3: [
        # Cases 5-6 shared with S234
        # Case 7: Move source K15 -> J14
        {
            'desc': 'Move PS K15 -> J14 (K15 now water)',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': PS_SOURCE},
            'sources': ['J14'],
        },
        # Case 8: Add G13
        {
            'desc': 'Add G13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None},
            'sources': ['J14'],
        },
        # Case 9: Load source at H13
        {
            'desc': 'PS at H13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None, 'H13': PS_SOURCE},
            'sources': ['J14', 'H13'],
        },
        # Case 10: Add J13
        {
            'desc': 'Add J13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None, 'H13': PS_SOURCE, 'J13': None},
            'sources': ['J14', 'H13'],
        },
    ],
    4: [
        # Cases 5-6 shared with S234
        # Case 7: Add J14 (normal assembly)
        {
            'desc': 'Add J14',
            'loaded': {'K15': PS_SOURCE, 'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': None},
            'sources': ['K15'],
        },
        # Case 8: Add G13
        {
            'desc': 'Add G13',
            'loaded': {'K15': PS_SOURCE, 'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': None, 'G13': None},
            'sources': ['K15'],
        },
        # Case 9: Move source K15 -> H13 (K15 becomes water)
        {
            'desc': 'Move PS K15 -> H13 (K15 now water)',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': None,
                       'G13': None, 'H13': PS_SOURCE},
            'sources': ['H13'],
        },
        # Case 10: Add J13
        {
            'desc': 'Add J13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': None, 'H14': None, 'J14': None,
                       'G13': None, 'H13': PS_SOURCE, 'J13': None},
            'sources': ['H13'],
        },
    ],
    5: [
        # Case 5: Source loaded at G14
        {
            'desc': 'PS at G14',
            'loaded': {'K15': PS_SOURCE, 'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE},
            'sources': ['K15', 'G14'],
        },
        # Case 6: Add H14
        {
            'desc': 'Add H14',
            'loaded': {'K15': PS_SOURCE, 'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE, 'H14': None},
            'sources': ['K15', 'G14'],
        },
        # Case 7: Move source K15 -> J14 (K15 becomes water)
        {
            'desc': 'Move PS K15 -> J14 (K15 now water)',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE, 'H14': None, 'J14': PS_SOURCE},
            'sources': ['G14', 'J14'],
        },
        # Case 8: Add G13
        {
            'desc': 'Add G13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None},
            'sources': ['G14', 'J14'],
        },
        # Case 9: Load source at H13
        {
            'desc': 'PS at H13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None, 'H13': PS_SOURCE},
            'sources': ['G14', 'J14', 'H13'],
        },
        # Case 10: Add J13
        {
            'desc': 'Add J13',
            'loaded': {'J15': None, 'H15': None, 'G15': None,
                       'G14': PS_SOURCE, 'H14': None, 'J14': PS_SOURCE,
                       'G13': None, 'H13': PS_SOURCE, 'J13': None},
            'sources': ['G14', 'J14', 'H13'],
        },
    ],
}

# Strategies 2, 3, 4 use shared cases 5-6 then their own cases 7-10
# Full 10-case list is assembled in build_full_strategy_cases()

# =============================================================================
# BEAVRS GEOMETRY CONSTANTS (from generate_loading_sequence.py)
# =============================================================================

COL_LETTERS = ['R', 'P', 'N', 'M', 'L', 'K', 'J', 'H', 'G', 'F', 'E', 'D', 'C', 'B', 'A']
LETTER_TO_COL = {letter: i + 1 for i, letter in enumerate(COL_LETTERS)}

ASSEMBLY_PITCH = 21.504
PIN_PITCH = 1.25984
WATER_UNIVERSE = '70'

BAFFLE_UNIVERSES = {'81', '82', '83', '84', '85', '86', '87', '88', '89',
                    '91', '92', '93', '99'}

CORE_LATTICE_UIDS = {
    '200', '201',
    '283', '284', '285',
    '287', '288', '289', '290', '291', '292', '293', '294',
    '701', '702', '703', '704', '705', '713',
}

STRUCTURAL_LATTICES = {'270', '280', '282'}

SOURCE_PIN_ROW = 11
SOURCE_PIN_COL = 8
SOURCE_X_LOCAL = (SOURCE_PIN_COL - 8) * PIN_PITCH   # 0.0
SOURCE_Y_LOCAL = (8 - SOURCE_PIN_ROW) * PIN_PITCH    # -3.780

Z_MIDPLANE = 219.628

CF252_NEUTRON_RATE = 2.3038e9  # n/s per mg
CF252_MASS_MG = 1.0

# All positions used across all strategies
ALL_POSITIONS = [
    ('K15', 6, 15),
    ('J15', 7, 15),
    ('H15', 8, 15),
    ('G15', 9, 15),
    ('G14', 9, 14),
    ('H14', 8, 14),
    ('J14', 7, 14),
    ('G13', 9, 13),
    ('H13', 8, 13),
    ('J13', 7, 13),
]

LABEL_TO_COLROW = {label: (col, row) for label, col, row in ALL_POSITIONS}

# =============================================================================
# LATTICE PARSING (from generate_loading_sequence.py)
# =============================================================================

def expand_fill_tokens(tokens):
    values = []
    i = 0
    while i < len(tokens):
        tok = tokens[i]
        if i + 1 < len(tokens):
            next_tok = tokens[i + 1].upper()
            if next_tok.endswith('R'):
                count = int(next_tok[:-1])
                values.extend([tok] * (count + 1))
                i += 2
                continue
        values.append(tok)
        i += 1
    return values


def compress_fill_tokens(values):
    if not values:
        return []
    tokens = []
    i = 0
    while i < len(values):
        val = values[i]
        count = 1
        while i + count < len(values) and values[i + count] == val:
            count += 1
        if count > 1:
            tokens.append(val)
            tokens.append(f'{count - 1}R')
        else:
            tokens.append(val)
        i += count
    return tokens


def format_fill_row(values):
    compressed = compress_fill_tokens(values)
    return '     ' + ' '.join(compressed)


def pos_to_physical(col, row):
    x = (col - 8) * ASSEMBLY_PITCH
    y = (8 - row) * ASSEMBLY_PITCH
    return x, y


def pos_to_file_indices(col, row):
    x = col - 8
    y = 8 - row
    fill_row = 9 - y
    fill_col = x + 9
    return fill_row, fill_col


def pos_to_mcnp_indices(col, row):
    x = col - 8
    y = 8 - row
    fill_row = y + 9
    fill_col = x + 9
    return fill_row, fill_col


def extract_lattice_fill(lines, universe_id):
    target = f'u={universe_id}'
    fill_start = None
    for i, line in enumerate(lines):
        stripped = line.strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            continue
        if target in stripped.replace(' ', '') and 'lat=' in stripped.lower():
            for j in range(i, len(lines)):
                if 'fill=' in lines[j].lower():
                    fill_start = j
                    break
            break
    if fill_start is None:
        return None
    all_tokens = []
    j = fill_start
    first_line = lines[j]
    fill_match = re.search(r'fill\s*=\s*-?\d+:\d+\s+-?\d+:\d+\s+-?\d+:\d+\s*(.*)',
                           first_line, re.IGNORECASE)
    if fill_match:
        rest = fill_match.group(1).strip()
        if rest:
            all_tokens.extend(rest.split())
    j += 1
    while j < len(lines) and len(all_tokens) < 19 * 19:
        stripped = lines[j].strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            j += 1
            continue
        if stripped and not lines[j].startswith(' ') and not lines[j].startswith('\t'):
            break
        tokens = stripped.split()
        if not tokens:
            j += 1
            continue
        all_tokens.extend(tokens)
        j += 1
    expanded = expand_fill_tokens(all_tokens)
    if len(expanded) < 19 * 19:
        return None
    grid = [expanded[r * 19:(r + 1) * 19] for r in range(19)]
    return grid


def find_lattice_fill_lines(lines, universe_id):
    target = f'u={universe_id}'
    fill_line = None
    for i, line in enumerate(lines):
        stripped = line.strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            continue
        if target in stripped.replace(' ', '') and 'lat=' in stripped.lower():
            for j in range(i, len(lines)):
                if 'fill=' in lines[j].lower():
                    fill_line = j
                    break
            break
    if fill_line is None:
        return None, None
    all_tokens = []
    j = fill_line
    first_line = lines[j]
    fill_match = re.search(r'fill\s*=\s*-?\d+:\d+\s+-?\d+:\d+\s+-?\d+:\d+\s*(.*)',
                           first_line, re.IGNORECASE)
    data_start = fill_line
    if fill_match:
        rest = fill_match.group(1).strip()
        if rest:
            all_tokens.extend(rest.split())
        else:
            data_start = fill_line + 1
    j += 1
    while j < len(lines) and len(expand_fill_tokens(all_tokens)) < 19 * 19:
        stripped = lines[j].strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            j += 1
            continue
        if stripped and not lines[j].startswith(' ') and not lines[j].startswith('\t'):
            break
        tokens = stripped.split()
        if not tokens:
            j += 1
            continue
        all_tokens.extend(tokens)
        j += 1
    return data_start, j - 1


def get_all_core_lattice_universes(lines):
    found = set()
    for uid in CORE_LATTICE_UIDS:
        target = f'u={uid}'
        for line in lines:
            stripped = line.strip()
            if stripped.startswith('c') or stripped.startswith('C'):
                continue
            if target in stripped.replace(' ', '') and 'lat=' in stripped.lower():
                found.add(uid)
                break
    return found


def sparsify_lattice(grid, keep_positions):
    new_grid = []
    for fill_row in range(19):
        new_row = []
        for fill_col in range(19):
            val = grid[fill_row][fill_col]
            if val in BAFFLE_UNIVERSES:
                new_row.append(val)
            elif (fill_row, fill_col) in keep_positions:
                override = keep_positions[(fill_row, fill_col)]
                new_row.append(override if override is not None else val)
            else:
                new_row.append(WATER_UNIVERSE)
        new_grid.append(new_row)
    return new_grid


def find_assembly_lattice_block(lines, universe_id):
    target = f'u={universe_id}'
    cell_start = None
    for i, line in enumerate(lines):
        stripped = line.strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            continue
        if target in stripped.replace(' ', '') and 'lat=' in stripped.lower():
            cell_start = i
            break
    if cell_start is None:
        return None, None
    fill_start, fill_end = find_lattice_fill_lines(lines, universe_id)
    if fill_end is None:
        return cell_start, cell_start
    return cell_start, fill_end


def create_yflipped_assembly(lines, orig_uid, new_uid, new_cell_num):
    grid = extract_lattice_fill(lines, orig_uid)
    if grid is None:
        return []
    flipped_grid = list(reversed(grid))
    cell_start, cell_end = find_assembly_lattice_block(lines, orig_uid)
    if cell_start is None:
        return []
    cell_line = lines[cell_start]
    new_cell_line = re.sub(r'^\s*(\d+)', f'{new_cell_num}', cell_line)
    new_cell_line = re.sub(r'u=\d+', f'u={new_uid}', new_cell_line)
    new_lines = [f'c ---- u={new_uid}: Y-FLIPPED copy of u={orig_uid} ----']
    new_lines.append(new_cell_line)
    fill_line_idx = None
    for i in range(cell_start, cell_end + 1):
        if 'fill=' in lines[i].lower():
            fill_line_idx = i
            break
    if fill_line_idx is not None and fill_line_idx != cell_start:
        new_lines.append(lines[fill_line_idx])
    for row in range(19):
        new_lines.append(format_fill_row(flipped_grid[row]))
    return new_lines


def build_flip_map(lines, loading_positions):
    position_variants = {}
    all_asym_unis = set()
    for label, col, row in loading_positions:
        fr, fc = pos_to_file_indices(col, row)
        variants = {}
        for uid in sorted(CORE_LATTICE_UIDS):
            grid = extract_lattice_fill(lines, uid)
            if grid is None:
                continue
            val = grid[fr][fc]
            if val not in BAFFLE_UNIVERSES and val != '70':
                variants[uid] = val
                assy_grid = extract_lattice_fill(lines, val)
                if assy_grid is not None:
                    is_asym = any(
                        assy_grid[i][j] != assy_grid[18 - i][j]
                        for i in range(9)
                        for j in range(len(assy_grid[i]))
                        if 18 - i < len(assy_grid)
                    )
                    if is_asym:
                        all_asym_unis.add(val)
        position_variants[label] = variants

    max_uid = 0
    max_cell = 0
    for line in lines:
        stripped = line.strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            continue
        for m in re.findall(r'u=(\d+)', stripped):
            max_uid = max(max_uid, int(m))
        m = re.match(r'^\s*(\d+)\s', stripped)
        if m:
            max_cell = max(max_cell, int(m.group(1)))

    flip_map = {}
    flip_blocks = []
    next_uid = max_uid + 1
    next_cell = max_cell + 1
    for orig_uid in sorted(all_asym_unis, key=int):
        new_uid = str(next_uid)
        flip_map[orig_uid] = new_uid
        block = create_yflipped_assembly(lines, orig_uid, new_uid, next_cell)
        if block:
            flip_blocks.append(block)
        next_uid += 1
        next_cell += 1
    return flip_map, flip_blocks, position_variants


# =============================================================================
# INPUT GENERATION
# =============================================================================

def build_full_strategy_cases(strategy_num):
    """
    Assemble the full 10-case list for a given strategy.
    Cases 1-4 are always shared.
    Strategies 2,3,4 also share cases 5-6 (shared_s234).
    """
    cases = []

    # Cases 1-4: all shared
    for i, c in enumerate(SHARED_CASES):
        cases.append({'case_num': i + 1, 'shared_key': c['label'], **c})

    if strategy_num in (2, 3, 4):
        # Cases 5-6: shared among s234
        for i, c in enumerate(SHARED_S234_CASES):
            cases.append({'case_num': i + 5, 'shared_key': c['label'], **c})
        # Cases 7-10: strategy-specific
        for i, c in enumerate(STRATEGY_CASES[strategy_num]):
            cases.append({'case_num': i + 7, 'shared_key': None, **c})
    else:
        # Cases 5-10: all strategy-specific
        for i, c in enumerate(STRATEGY_CASES[strategy_num]):
            cases.append({'case_num': i + 5, 'shared_key': None, **c})

    return cases


def generate_mcnp_input(lines, case_def, present_uids, flip_map, flip_blocks,
                        position_variants, run_type='totnu'):
    """
    Generate MCNP input lines for a given case definition and run type.
    run_type: 'wwg' | 'totnu' | 'nonu'
    """
    output_lines = list(lines)

    loaded = case_def['loaded']
    sources = case_def['sources']
    desc = case_def['desc']
    run_label = {'wwg': 'WWG', 'totnu': 'TOTNU', 'nonu': 'NONU'}[run_type]

    # Title
    output_lines[0] = f"BEAVRS - {desc} [{run_label}]"

    # Build per-lattice keep positions
    per_lattice_keep = {}
    for uid in sorted(present_uids):
        keep = {}
        for label, uni_override in loaded.items():
            col, row = LABEL_TO_COLROW[label]
            fr_mcnp, fc_mcnp = pos_to_mcnp_indices(col, row)
            if uni_override == PS_SOURCE:
                # Use this position's own assembly universe (PS housing)
                assy_uid = position_variants.get(label, {}).get(uid)
            elif uni_override is None:
                assy_uid = position_variants.get(label, {}).get(uid)
            else:
                assy_uid = uni_override
            if assy_uid is None:
                continue
            if assy_uid in flip_map:
                assy_uid = flip_map[assy_uid]
            keep[(fr_mcnp, fc_mcnp)] = assy_uid
        per_lattice_keep[uid] = keep

    # Modify lattice fills
    for uid in sorted(present_uids):
        grid = extract_lattice_fill(output_lines, uid)
        if grid is None:
            continue
        new_grid = sparsify_lattice(grid, per_lattice_keep.get(uid, {}))
        fill_start, fill_end = find_lattice_fill_lines(output_lines, uid)
        if fill_start is None:
            continue
        header_line = output_lines[fill_start]
        if 'fill=' not in header_line.lower():
            data_lines = [format_fill_row(new_grid[r]) for r in range(19)]
            output_lines[fill_start:fill_end + 1] = data_lines
        else:
            fill_match = re.search(
                r'(.*fill\s*=\s*-?\d+:\d+\s+-?\d+:\d+\s+-?\d+:\d+)\s*(.*)',
                header_line, re.IGNORECASE)
            if fill_match:
                new_header = fill_match.group(1)
                data_lines = [new_header] + [format_fill_row(new_grid[r]) for r in range(19)]
                output_lines[fill_start:fill_end + 1] = data_lines
            else:
                data_lines = [format_fill_row(new_grid[r]) for r in range(19)]
                output_lines[fill_start + 1:fill_end + 1] = data_lines

    # Source positions - build si2/sp2
    src_x_list = []
    src_y_list = []
    for src_label in sources:
        col, row = LABEL_TO_COLROW[src_label]
        assy_x, assy_y = pos_to_physical(col, row)
        src_x_list.append(assy_x + SOURCE_X_LOCAL)
        src_y_list.append(assy_y + SOURCE_Y_LOCAL)

    # Update si2 / sp2 / sdef
    for i, line in enumerate(output_lines):
        stripped = line.strip().lower()
        if stripped.startswith('si2'):
            pos_str = '  '.join(f'{x:.3f}  {y:.3f}  {Z_MIDPLANE:.3f}'
                                for x, y in zip(src_x_list, src_y_list))
            output_lines[i] = f'si2  L   {pos_str}    $ sources: {", ".join(sources)}'
            break
    for i, line in enumerate(output_lines):
        stripped = line.strip().lower()
        if stripped.startswith('sp2'):
            weight = 1.0 / len(sources)
            output_lines[i] = 'sp2  ' + '  '.join([f'{weight:.4f}'] * len(sources))
            break
    for i, line in enumerate(output_lines):
        stripped = line.strip().lower()
        if stripped.startswith('sdef'):
            output_lines[i] = 'sdef erg=d1 pos=d2'
            break

    # Insert y-flipped assemblies before cell/surface separator
    if flip_blocks:
        insert_marker = None
        for i, line in enumerate(output_lines):
            if line.strip() == '' and i > 100:
                for j in range(i + 1, min(i + 5, len(output_lines))):
                    if 'SURFACE' in output_lines[j].upper():
                        insert_marker = i
                        break
                if insert_marker is not None:
                    break
        if insert_marker is not None:
            flip_lines = [
                'c =============================================================================',
                'c  Y-FLIPPED ASSEMBLY LATTICES (south-side placement)',
                'c ============================================================================='
            ]
            for block in flip_blocks:
                flip_lines.extend(block)
            output_lines[insert_marker:insert_marker] = flip_lines

    # TOTNU / NONU toggle
    for i, line in enumerate(output_lines):
        stripped = line.strip()
        if stripped == 'TOTNU':
            if run_type == 'nonu':
                output_lines[i] = 'NONU'
            else:
                output_lines[i] = 'TOTNU'
            break
        if stripped == 'NONU':
            if run_type != 'nonu':
                output_lines[i] = 'TOTNU'
            break

    # WWG card: only present in wwg run; remove for totnu/nonu
    if run_type in ('totnu', 'nonu'):
        for i, line in enumerate(output_lines):
            if line.strip().upper().startswith('WWG '):
                output_lines[i] = 'c (removed for non-WWG run) ' + line.rstrip()
                break

    return output_lines


# =============================================================================
# LOGGING
# =============================================================================

LOG_FILE = 'run_log.json'


def load_log():
    if os.path.exists(LOG_FILE):
        with open(LOG_FILE, 'r') as f:
            return json.load(f)
    return {}


def save_log(log):
    with open(LOG_FILE, 'w') as f:
        json.dump(log, f, indent=2)


def log_key(strategy, case_num, run_type):
    return f's{strategy}_c{case_num:02d}_{run_type}'


def log_status(log, strategy, case_num, run_type):
    return log.get(log_key(strategy, case_num, run_type), {}).get('status', 'pending')


def log_set(log, strategy, case_num, run_type, status, **kwargs):
    key = log_key(strategy, case_num, run_type)
    if key not in log:
        log[key] = {}
    log[key]['status'] = status
    log[key]['timestamp'] = datetime.now().isoformat()
    log[key].update(kwargs)
    save_log(log)


def glog(msg):
    """Print and append to global log file."""
    ts = datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    line = f'[{ts}] {msg}'
    print(line)
    with open('global_run.log', 'a') as f:
        f.write(line + '\n')


# =============================================================================
# MCNP EXECUTION
# =============================================================================

def run_mcnp(mcnp_exe, inp_path, outp_path, runtpe_path, wwinp_path=None,
             wwout_path=None, ctme=25, nps=None, tasks=20):
    """
    Run MCNP and return (success, fatal_error_msg).
    success=True means run completed without fatal error.
    """
    cmd = [mcnp_exe,
           f'inp={inp_path}',
           f'outp={outp_path}',
           f'runtpe={runtpe_path}',
           'tasks', str(tasks)]
    if wwinp_path and os.path.exists(wwinp_path):
        cmd.append(f'wwinp={wwinp_path}')
    if wwout_path:
        cmd.append(f'wwout={wwout_path}')

    glog(f'  Running: {" ".join(cmd)}')
    t0 = time.time()
    result = subprocess.run(cmd, capture_output=True, text=True)
    elapsed = time.time() - t0

    # Check for fatal errors
    fatal_msg = None
    combined = result.stdout + result.stderr
    if result.returncode != 0:
        fatal_msg = f'Non-zero return code: {result.returncode}'
    elif 'fatal error' in combined.lower():
        for line in combined.splitlines():
            if 'fatal error' in line.lower():
                fatal_msg = line.strip()
                break

    if fatal_msg:
        glog(f'  FATAL ERROR after {elapsed:.1f}s: {fatal_msg}')
        if combined.strip():
            for line in combined.strip().splitlines()[:20]:
                glog(f'    >> {line}')
    elif elapsed < 5.0:
        glog(f'  Completed in {elapsed:.1f}s (WARNING: suspiciously fast)')
        if combined.strip():
            for line in combined.strip().splitlines()[:20]:
                glog(f'    >> {line}')
    else:
        glog(f'  Completed in {elapsed:.1f}s')

    return fatal_msg is None, fatal_msg


def check_tally_stats(outp_path, rel_err_threshold=0.05):
    """
    Parse MCNP output for tally 4 thermal bin (energy < 6.25e-7).
    Returns (flux, rel_err, stats_passed) or (None, None, False) on failure.
    Also checks that all 10 statistical checks passed for tally 4.
    """
    if not os.path.exists(outp_path):
        return None, None, False

    with open(outp_path, 'r', errors='replace') as f:
        content = f.read()

    # Find tally 4 result - thermal bin (first energy bin < 6.25e-7)
    flux = None
    rel_err = None
    pattern = re.compile(
        r'1tally\s+4\s.*?cell\s+9902.*?6\.2500E-07\s+([\d.E+\-]+)\s+([\d.E+\-]+)',
        re.DOTALL
    )
    m = pattern.search(content)
    if m:
        flux = float(m.group(1))
        rel_err = float(m.group(2))

    if flux is None:
        # Alternate parse: scan line by line
        lines = content.splitlines()
        in_tally4 = False
        in_9902 = False
        for line in lines:
            if '1tally        4' in line:
                in_tally4 = True
                in_9902 = False
            if in_tally4 and '9902' in line:
                in_9902 = True
            if in_tally4 and in_9902 and '6.2500E-07' in line:
                parts = line.split()
                try:
                    flux = float(parts[1])
                    rel_err = float(parts[2])
                except (IndexError, ValueError):
                    pass
                break
            if in_tally4 and line.strip().startswith('1tally') and '4' not in line:
                in_tally4 = False

    if flux is None:
        return None, None, False

    # Check statistical tests for tally 4
    stats_passed = False
    if 'tally        4' in content:
        # Look for "passed the 10 statistical checks"
        if re.search(r'4\s+passed the 10 statistical checks', content):
            stats_passed = True

    # Apply thresholds
    if rel_err is not None and rel_err > rel_err_threshold:
        return flux, rel_err, False

    return flux, rel_err, stats_passed


# =============================================================================
# DIRECTORY HELPERS
# =============================================================================

def case_dir(base, strategy, case_num, shared_key=None):
    """Return the directory for a given strategy/case."""
    if shared_key is not None:
        if shared_key.startswith('shared_s234'):
            return os.path.join(base, 'shared_s234', shared_key)
        else:
            return os.path.join(base, 'shared', shared_key)
    return os.path.join(base, f'strategy_{strategy}', f'case_{case_num:02d}')


def inp_name(strategy, case_num, run_type, shared_key=None):
    if shared_key:
        prefix = shared_key
    else:
        prefix = f's{strategy}_c{case_num:02d}'
    return f'{prefix}_{run_type}.i'


def outp_name(strategy, case_num, run_type, shared_key=None):
    if shared_key:
        prefix = shared_key
    else:
        prefix = f's{strategy}_c{case_num:02d}'
    return f'{prefix}_{run_type}.outp'


def runtpe_name(strategy, case_num, run_type, shared_key=None):
    if shared_key:
        prefix = shared_key
    else:
        prefix = f's{strategy}_c{case_num:02d}'
    return f'{prefix}_{run_type}.runtpe'


# =============================================================================
# RESULTS PARSING
# =============================================================================

def parse_results(base_dir, log):
    """
    Parse all completed MCNP outputs.
    Returns results dict: {(strategy, case_num): {totnu_flux, totnu_err, nonu_flux, nonu_err, fs_ratio}}
    """
    results = {}

    all_cases = []
    # Shared cases 1-4 (attributed to all strategies)
    for strat in range(1, 6):
        full = build_full_strategy_cases(strat)
        for case in full:
            all_cases.append((strat, case))

    seen = set()
    for strat, case in all_cases:
        case_num = case['case_num']
        shared_key = case.get('shared_key')
        key = (strat, case_num)
        if key in seen:
            continue
        seen.add(key)

        cdir = case_dir(base_dir, strat, case_num, shared_key)

        # Determine actual strategy/case for log lookup
        # For shared cases, stored under strategy=0 in log
        log_strat = 0 if shared_key else strat

        totnu_outp = os.path.join(cdir, outp_name(log_strat, case_num, 'totnu', shared_key))
        nonu_outp = os.path.join(cdir, outp_name(log_strat, case_num, 'nonu', shared_key))

        totnu_flux, totnu_err, _ = check_tally_stats(totnu_outp)
        nonu_flux, nonu_err, _ = check_tally_stats(nonu_outp)

        fs_ratio = None
        if totnu_flux and nonu_flux and nonu_flux > 0:
            fs_ratio = totnu_flux / nonu_flux

        results[key] = {
            'totnu_flux': totnu_flux,
            'totnu_err': totnu_err,
            'nonu_flux': nonu_flux,
            'nonu_err': nonu_err,
            'fs_ratio': fs_ratio,
            'desc': case['desc'],
        }

    return results


# =============================================================================
# TABULATION
# =============================================================================

def write_summary_tables(results, output_dir='.'):
    """Write two output files: per-case table and strategy summary."""
    os.makedirs(output_dir, exist_ok=True)

    # ---- File 1: Full per-case table ----
    full_path = os.path.join(output_dir, 'results_all_cases.txt')
    with open(full_path, 'w') as f:
        f.write('BEAVRS Loading Strategy - Full Results\n')
        f.write(f'Generated: {datetime.now().strftime("%Y-%m-%d %H:%M:%S")}\n')
        f.write('=' * 100 + '\n\n')
        header = f'{"Strat":>6}  {"Case":>4}  {"TOTNU Flux":>14}  {"Err":>6}  {"NONU Flux":>14}  {"Err":>6}  {"F/S Ratio":>10}  Description\n'
        f.write(header)
        f.write('-' * 100 + '\n')
        for strat in range(1, 6):
            for case_num in range(1, 11):
                r = results.get((strat, case_num))
                if r is None:
                    f.write(f'{strat:>6}  {case_num:>4}  {"---":>14}  {"---":>6}  {"---":>14}  {"---":>6}  {"---":>10}  (not run)\n')
                    continue
                tf = f"{r['totnu_flux']:.4E}" if r['totnu_flux'] else '---'
                te = f"{r['totnu_err']:.4f}" if r['totnu_err'] else '---'
                nf = f"{r['nonu_flux']:.4E}" if r['nonu_flux'] else '---'
                ne = f"{r['nonu_err']:.4f}" if r['nonu_err'] else '---'
                fs = f"{r['fs_ratio']:.4f}" if r['fs_ratio'] else '---'
                f.write(f'{strat:>6}  {case_num:>4}  {tf:>14}  {te:>6}  {nf:>14}  {ne:>6}  {fs:>10}  {r["desc"]}\n')
            f.write('\n')

    # ---- File 2: Strategy summary ----
    summary_path = os.path.join(output_dir, 'results_strategy_summary.txt')
    with open(summary_path, 'w') as f:
        f.write('BEAVRS Loading Strategy - Summary & Recommendation\n')
        f.write(f'Generated: {datetime.now().strftime("%Y-%m-%d %H:%M:%S")}\n')
        f.write('=' * 90 + '\n\n')
        f.write('Selection criterion:\n')
        f.write('  For each strategy, find the case with the lowest thermal flux (bottleneck step).\n')
        f.write('  The best strategy is the one whose bottleneck flux is highest\n')
        f.write('  (i.e. highest minimum = best worst-case detector signal).\n\n')

        f.write(f'{"Rank":>4}  {"Strat":>5}  {"Min TOTNU Flux":>14}  {"Err":>6}  '
                f'{"Bottleneck":>10}  {"Avg F/S":>10}  {"# Src":>5}  Bottleneck Description\n')
        f.write('-' * 90 + '\n')

        source_counts = {1: 2, 2: 1, 3: 2, 4: 1, 5: 3}
        strat_metrics = {}

        for strat in range(1, 6):
            fluxes = {}
            fs_ratios = {}
            descs = {}
            for case_num in range(1, 11):
                r = results.get((strat, case_num))
                if r and r['totnu_flux']:
                    fluxes[case_num] = (r['totnu_flux'], r['totnu_err'])
                    descs[case_num] = r['desc']
                if r and r['fs_ratio']:
                    fs_ratios[case_num] = r['fs_ratio']

            if not fluxes:
                strat_metrics[strat] = None
                continue

            min_case = min(fluxes, key=lambda c: fluxes[c][0])
            min_flux, min_err = fluxes[min_case]

            # Average F/S ratio (informational)
            avg_fs = None
            if fs_ratios:
                avg_fs = sum(fs_ratios.values()) / len(fs_ratios)

            strat_metrics[strat] = {
                'min_flux': min_flux, 'min_err': min_err,
                'min_case': min_case, 'min_desc': descs[min_case],
                'avg_fs': avg_fs,
            }

        # Rank by highest minimum flux (best worst-case)
        valid = {s: m for s, m in strat_metrics.items() if m is not None}
        ranked = sorted(valid.keys(), key=lambda s: -valid[s]['min_flux'])

        for rank, strat in enumerate(ranked, 1):
            m = valid[strat]
            avg_str = f'{m["avg_fs"]:.4f}' if m['avg_fs'] is not None else '---'
            f.write(f'{rank:>4}  {strat:>5}  {m["min_flux"]:.4E}  {m["min_err"]:.4f}  '
                    f'{"Case "+str(m["min_case"]):>10}  {avg_str:>10}  '
                    f'{source_counts[strat]:>5}  {m["min_desc"]}\n')

        # Strategies with no results
        for strat in range(1, 6):
            if strat_metrics[strat] is None:
                f.write(f'{"---":>4}  {strat:>5}  {"---":>14}  {"---":>6}  '
                        f'{"---":>10}  {"---":>10}  {source_counts[strat]:>5}  (no results)\n')

        # Recommendation
        f.write('\n' + '=' * 90 + '\n')
        f.write('RECOMMENDATION\n')
        f.write('=' * 90 + '\n')
        if ranked:
            best = ranked[0]
            m = valid[best]
            f.write(f'\n  >>> Best strategy: Strategy {best} <<<\n\n')
            f.write(f'  Highest minimum thermal flux: {m["min_flux"]:.4E} '
                    f'(+/- {m["min_err"]:.4f}) at Case {m["min_case"]}\n')
            f.write(f'  Bottleneck step: {m["min_desc"]}\n')
            f.write(f'  Number of sources at final loading: {source_counts[best]}\n')
            if m['avg_fs'] is not None:
                f.write(f'  Average F/S ratio: {m["avg_fs"]:.4f}\n')
            f.write('\n  All strategies ranked by bottleneck flux (best to worst):\n')
            for rank, strat in enumerate(ranked, 1):
                mx = valid[strat]
                f.write(f'    {rank}. Strategy {strat}: min flux = {mx["min_flux"]:.4E} '
                        f'at Case {mx["min_case"]} ({mx["min_desc"]})\n')
        else:
            f.write('\nInsufficient results to make recommendation.\n')

    glog(f'Tables written: {full_path}, {summary_path}')
    return full_path, summary_path


# =============================================================================
# MAIN RUNNER
# =============================================================================

def main():
    parser = argparse.ArgumentParser(description='BEAVRS loading strategy runner')
    parser.add_argument('fullcore', help='Path to BEAVRS_fullcore.i')
    parser.add_argument('--mcnp', default='mcnp6', help='MCNP executable name')
    parser.add_argument('--ctme', type=int, default=25, help='MCNP CTME (minutes)')
    parser.add_argument('--nps', type=int, default=None, help='Override NPS')
    parser.add_argument('--tasks', type=int, default=20, help='MCNP tasks (parallel)')
    parser.add_argument('--basedir', default='.', help='Base output directory')
    parser.add_argument('--gen-only', action='store_true', help='Generate inputs only, do not run MCNP')
    parser.add_argument('--parse-only', action='store_true', help='Parse existing outputs only')
    parser.add_argument('--results-dir', default='results', help='Directory for summary tables')
    args = parser.parse_args()

    glog('=' * 60)
    glog('BEAVRS Loading Strategy Runner started')
    glog(f'Full core input: {args.fullcore}')

    if not args.parse_only:
        if not os.path.exists(args.fullcore):
            glog(f'ERROR: {args.fullcore} not found')
            sys.exit(1)

        glog('Reading and parsing full core input...')
        with open(args.fullcore, 'r') as fh:
            raw = fh.read().replace('\r\n', '\n')
        base_lines = raw.split('\n')

        present_uids = get_all_core_lattice_universes(base_lines)
        glog(f'Found {len(present_uids)} core lattice universes')

        ref_grid = extract_lattice_fill(base_lines, '200')
        if ref_grid is None:
            glog('ERROR: Could not parse u=200')
            sys.exit(1)

        glog('Building flip map and position variants...')
        flip_map, flip_blocks, position_variants = build_flip_map(base_lines, ALL_POSITIONS)
        glog(f'  {len(flip_map)} asymmetric universes need y-flipping')

    log = load_log()

    # ---- GENERATE AND RUN ----
    if not args.parse_only:

        # Track which shared cases have already been generated/run
        shared_done = {}  # shared_key -> {'wwg': path, 'totnu': path, 'nonu': path, 'wwinp': path}

        for strat in range(1, 6):
            glog(f'\n{"="*60}')
            glog(f'STRATEGY {strat}')
            full_cases = build_full_strategy_cases(strat)

            # Track last successful CTME per run type within this strategy
            # Resets to base ctme at each new strategy
            last_ctme = {'totnu': args.ctme, 'nonu': args.ctme}

            for case in full_cases:
                case_num = case['case_num']
                shared_key = case.get('shared_key')
                cdir = case_dir(args.basedir, strat, case_num, shared_key)
                os.makedirs(cdir, exist_ok=True)

                # For log purposes, shared cases use strat=0
                log_strat = 0 if shared_key else strat

                glog(f'\n  Case {case_num}: {case["desc"]}')

                # ---- SHARED CASE: reuse if already done ----
                if shared_key and shared_key in shared_done:
                    glog(f'    Shared case {shared_key} already run, reusing results')
                    # Copy wwinp into current strategy dir if needed (for reference)
                    continue

                # ---- GENERATE INPUTS (totnu and nonu only) ----
                for run_type in ('totnu', 'nonu'):
                    iname = inp_name(log_strat, case_num, run_type, shared_key)
                    inp_path = os.path.join(cdir, iname)

                    if log_status(log, log_strat, case_num, f'{run_type}_gen') == 'complete':
                        glog(f'    [{run_type}] Input already generated, skipping')
                        continue

                    out_lines = generate_mcnp_input(
                        base_lines, case, present_uids, flip_map, flip_blocks,
                        position_variants, run_type=run_type
                    )

                    # Set CTME / NPS
                    ctme_set = False
                    nps_set = False
                    for i, line in enumerate(out_lines):
                        stripped = line.strip().upper()
                        if stripped.startswith('CTME'):
                            out_lines[i] = f'CTME {args.ctme}'
                            ctme_set = True
                        if stripped.startswith('NPS') and args.nps:
                            out_lines[i] = f'NPS {args.nps}'
                            nps_set = True
                    if not ctme_set:
                        out_lines.append(f'CTME {args.ctme}')
                    if args.nps and not nps_set:
                        out_lines.append(f'NPS {args.nps}')

                    with open(inp_path, 'w') as fh:
                        fh.write('\n'.join(out_lines))

                    log_set(log, log_strat, case_num, f'{run_type}_gen', 'complete',
                            inp=inp_path)
                    glog(f'    [{run_type}] Input written: {inp_path}')

                if args.gen_only:
                    continue

                # ---- Run a transport case with retry on increasing CTME ----
                CTME_INCREMENT = 15  # minutes added per retry

                def update_ctme_in_input(inp_path, new_ctme):
                    """Rewrite the CTME value in an existing MCNP input file."""
                    with open(inp_path, 'r') as fh:
                        lines_in = fh.readlines()
                    found = False
                    for i, line in enumerate(lines_in):
                        if line.strip().upper().startswith('CTME'):
                            lines_in[i] = f'CTME {new_ctme}\n'
                            found = True
                            break
                    if not found:
                        lines_in.append(f'CTME {new_ctme}\n')
                    with open(inp_path, 'w') as fh:
                        fh.writelines(lines_in)

                def run_transport(run_type, start_ctme):
                    """Run totnu or nonu. Retry with +15 min CTME until stats pass.
                    Returns (flux, rel_err, passed, final_ctme)."""
                    key = log_key(log_strat, case_num, run_type)
                    entry = log.get(key, {})
                    status = entry.get('status', 'pending')

                    if status == 'complete':
                        glog(f'    [{run_type}] Already complete, skipping')
                        opath = os.path.join(cdir, outp_name(log_strat, case_num, run_type, shared_key))
                        completed_ctme = entry.get('ctme', start_ctme)
                        flux, err_val, passed = check_tally_stats(opath)
                        return flux, err_val, passed, completed_ctme

                    # Resume at the last CTME if we were interrupted mid-retry,
                    # otherwise use the carried-forward start_ctme
                    current_ctme = entry.get('next_ctme', start_ctme)
                    if current_ctme > start_ctme:
                        glog(f'    [{run_type}] Resuming at CTME={current_ctme} (from previous attempt)')
                    elif start_ctme > args.ctme:
                        glog(f'    [{run_type}] Starting at CTME={start_ctme} (carried from prior case)')

                    iname_t = inp_name(log_strat, case_num, run_type, shared_key)
                    inp_path_t = os.path.join(cdir, iname_t)
                    outp_path_t = os.path.join(cdir, outp_name(log_strat, case_num, run_type, shared_key))
                    rtp_path_t = os.path.join(cdir, runtpe_name(log_strat, case_num, run_type, shared_key))

                    while True:
                        # Update CTME in the input file
                        update_ctme_in_input(inp_path_t, current_ctme)

                        # Delete old outp/runtpe so MCNP doesn't complain
                        for f_del in (outp_path_t, rtp_path_t):
                            if os.path.exists(f_del):
                                os.remove(f_del)

                        glog(f'    [{run_type}] Running (CTME={current_ctme})...')
                        log_set(log, log_strat, case_num, run_type, 'running',
                                ctme=current_ctme)
                        success, err_msg = run_mcnp(args.mcnp, inp_path_t, outp_path_t, rtp_path_t,
                                                    ctme=current_ctme, tasks=args.tasks)
                        if not success:
                            log_set(log, log_strat, case_num, run_type, 'failed', error=err_msg)
                            glog(f'    FATAL: {run_type.upper()} failed for s{strat} c{case_num}. Stopping.')
                            sys.exit(1)

                        flux, err_val, passed = check_tally_stats(outp_path_t)

                        if flux is not None:
                            glog(f'    [{run_type}] flux={flux:.4E}  err={err_val:.4f}  passed={passed}  CTME={current_ctme}')
                        else:
                            glog(f'    [{run_type}] WARNING: could not parse tally')

                        if passed or flux is None:
                            log_set(log, log_strat, case_num, run_type, 'complete',
                                    flux=flux, rel_err=err_val, passed=passed, ctme=current_ctme)
                            return flux, err_val, passed, current_ctme

                        # Not passed — increase CTME and save so we resume here
                        current_ctme += CTME_INCREMENT
                        log_set(log, log_strat, case_num, run_type, 'retry',
                                next_ctme=current_ctme)
                        glog(f'    [{run_type}] Stats not met, increasing CTME to {current_ctme} min...')

                # ---- Run TOTNU and NONU ----
                _, _, _, totnu_final = run_transport('totnu', last_ctme['totnu'])
                last_ctme['totnu'] = totnu_final

                _, _, _, nonu_final = run_transport('nonu', last_ctme['nonu'])
                last_ctme['nonu'] = nonu_final

                # Mark shared case as done
                if shared_key:
                    shared_done[shared_key] = cdir

    # ---- PARSE AND TABULATE ----
    glog('\nParsing results and writing tables...')
    results = parse_results(args.basedir, log)
    f1, f2 = write_summary_tables(results, output_dir=args.results_dir)
    glog(f'Done. Results in {args.results_dir}/')
    glog(f'  {f1}')
    glog(f'  {f2}')


if __name__ == '__main__':
    main()
