#!/usr/bin/env python3
"""
Generate MCNP input files for a 9-step core loading sequence
near the south Source Range Detector (9902) of the BEAVRS PWR model.

The loading sequence places assemblies progressively on the south side
of the core (rows 13-15), simulating the refueling startup procedure
described in Davidson et al. (ORNL).

Loading Sequence (south side, near SRD 9902):
  Case 1: SSA-bearing assembly (J14 type) placed at K15
  Case 2: Assembly loaded at J15
  Case 3: Assembly loaded at H15
  Case 4: Assembly loaded at G15
  Case 5: Assembly loaded at G14
  Case 6: Assembly loaded at H14
  Case 7: SSA moved from K15 to J14 (its design location)
  Case 8: Assembly loaded at G13
  Case 9: Assembly loaded at H13
  (Note: J13 would be case 10 but user requested 9 cases;
   the SSA move in case 7 replaces one load step)

Source: 1 microgram Cf-252 (~2.30e6 n/s) at fuel midplane (z=219.628 cm)
        in guide tube pin(11,8) of the SSA-bearing assembly (closest empty
        GT to south SRD that is not occupied by a BPRA).

Detector: South SRD (cell 9902) modeled as void with F4 flux tally.
          Multiply thermal bin (<0.625 eV) by 0.7 to get cps (WL-6376A).

Usage:
    python generate_loading_sequence.py BEAVRS_fullcore.i [--outdir outputs]
"""

import sys
import os
import re
import copy


# =============================================================================
# CONSTANTS
# =============================================================================

# BEAVRS coordinate system
COL_LETTERS = ['R', 'P', 'N', 'M', 'L', 'K', 'J', 'H', 'G', 'F', 'E', 'D', 'C', 'B', 'A']
LETTER_TO_COL = {letter: i + 1 for i, letter in enumerate(COL_LETTERS)}

ASSEMBLY_PITCH = 21.504    # cm
PIN_PITCH = 1.25984        # cm (17x17 lattice)

# Water universe used to replace empty positions
WATER_UNIVERSE = '70'

# Baffle/reflector universes (not assembly positions)
BAFFLE_UNIVERSES = {'81', '82', '83', '84', '85', '86', '87', '88', '89',
                    '91', '92', '93', '99'}

# Core-level lattice UIDs that contain assembly-specific fills
CORE_LATTICE_UIDS = {
    '200', '201',
    '283', '284', '285',
    '287', '288', '289', '290', '291', '292', '293', '294',
    '701', '702', '703', '704', '705', '713',
}

# Structural lattices (uniform fill, do NOT modify)
STRUCTURAL_LATTICES = {'270', '280', '282'}

# Cf-252 source: 1 microgram
# SF rate: 6.13e5 fissions/s, nu_bar=3.757 -> ~2.30e6 n/s
CF252_NEUTRON_RATE = 2.3038e6  # n/s per microgram
CF252_MASS_UG = 1.0

# Source pin location within assembly: pin(11,8) in 17x17
# This is the empty guide tube closest to the south SRD
# Local offset from assembly center:
#   x_local = (8 - 8) * pin_pitch = 0.0
#   y_local = (8 - 11) * pin_pitch = -3.780 cm
SOURCE_PIN_ROW = 11
SOURCE_PIN_COL = 8
SOURCE_X_LOCAL = (SOURCE_PIN_COL - 8) * PIN_PITCH   # 0.0 cm
SOURCE_Y_LOCAL = (8 - SOURCE_PIN_ROW) * PIN_PITCH    # -3.780 cm

# Fuel midplane
Z_MIDPLANE = 219.628  # cm

# Assembly positions for the loading sequence
# Format: (BEAVRS_label, col_number, row_number)
LOADING_POSITIONS = [
    ('K15', 6, 15),
    ('J15', 7, 15),
    ('H15', 8, 15),
    ('G15', 9, 15),
    ('G14', 9, 14),
    ('H14', 8, 14),
    ('J14', 7, 14),  # SSA final home
    ('G13', 9, 13),
    ('H13', 8, 13),
    ('J13', 7, 13),
]


def pos_to_physical(col, row):
    """Convert BEAVRS (col, row) to physical (x, y) in cm."""
    x = (col - 8) * ASSEMBLY_PITCH
    y = (8 - row) * ASSEMBLY_PITCH
    return x, y


def pos_to_file_indices(col, row):
    """Convert BEAVRS (col, row) to indices in the parsed fill array.
    
    The BEAVRS input file writes the lattice fill visually with the north
    side (y=+9) on the first line, going down to y=-9 on the last line.
    extract_lattice_fill reads lines top-to-bottom, so:
      grid[0]  = first file line = visual north = y=+9
      grid[18] = last file line  = visual south = y=-9
    
    This is INVERTED relative to how MCNP interprets fill=-9:9 -9:9,
    where the first 19 values correspond to y=-9 (south).
    
    This function returns indices for READING from the parsed grid.
    """
    x = col - 8
    y = 8 - row
    fill_row = 9 - y   # file layout: north at top (row 0)
    fill_col = x + 9
    return fill_row, fill_col


def pos_to_mcnp_indices(col, row):
    """Convert BEAVRS (col, row) to MCNP fill array indices.
    
    MCNP fill=-9:9 -9:9 reads sequentially:
      first 19 values  = y=-9 (south)
      last 19 values   = y=+9 (north)
    
    Since the file is y-inverted relative to MCNP interpretation,
    this returns the index where MCNP will PLACE the assembly.
    Use this when MODIFYING the grid for writing back.
    """
    x = col - 8
    y = 8 - row
    fill_row = y + 9    # MCNP order: south at row 0
    fill_col = x + 9
    return fill_row, fill_col


# =============================================================================
# LATTICE PARSING (reused from beavrs_sparse_core.py)
# =============================================================================

def expand_fill_tokens(tokens):
    """Expand MCNP fill shorthand (nR, nI, nM, nJ, etc.)."""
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
    """Compress fill values back to MCNP shorthand with nR repeats."""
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


def extract_lattice_fill(lines, universe_id):
    """Extract the 19x19 fill grid for a given universe from MCNP input lines."""
    target = f'u={universe_id}'
    fill_start = None

    for i, line in enumerate(lines):
        stripped = line.strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            continue
        if target in stripped.replace(' ', '') and 'lat=' in stripped.lower():
            # Found the lattice cell; fill starts next line or on continued lines
            for j in range(i, len(lines)):
                if 'fill=' in lines[j].lower():
                    fill_start = j
                    break
            break

    if fill_start is None:
        return None

    # Collect fill tokens across continuation lines
    all_tokens = []
    j = fill_start
    # Get tokens from the fill= line (after fill=...)
    first_line = lines[j]
    fill_match = re.search(r'fill\s*=\s*-?\d+:\d+\s+-?\d+:\d+\s+-?\d+:\d+\s*(.*)', 
                           first_line, re.IGNORECASE)
    if fill_match:
        rest = fill_match.group(1).strip()
        if rest:
            all_tokens.extend(rest.split())
    j += 1

    # Continue collecting tokens from subsequent lines
    while j < len(lines) and len(all_tokens) < 19 * 19:
        stripped = lines[j].strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            j += 1
            continue
        # Check for a new card (starts with a digit at beginning of line after no leading spaces)
        # Actually, continuation lines in MCNP start with spaces
        if stripped and not lines[j].startswith(' ') and not lines[j].startswith('\t'):
            break
        tokens = stripped.split()
        if not tokens:
            j += 1
            continue
        all_tokens.extend(tokens)
        j += 1

    # Expand shorthand
    expanded = expand_fill_tokens(all_tokens)

    # Reshape to 19x19
    if len(expanded) < 19 * 19:
        print(f"  WARNING: u={universe_id} has only {len(expanded)} fill values (expected 361)")
        return None

    grid = []
    for row in range(19):
        grid.append(expanded[row * 19:(row + 1) * 19])

    return grid


def find_lattice_fill_lines(lines, universe_id):
    """
    Find the start and end line indices of the fill array for a lattice universe.
    Returns (fill_data_start, fill_data_end) where fill_data_start is the first
    line containing fill values and fill_data_end is the last.
    """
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

    # Find end of fill data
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

    data_end = j - 1
    return data_start, data_end


def format_fill_row(values):
    """Format a single row of fill values with nR compression."""
    compressed = compress_fill_tokens(values)
    return '     ' + ' '.join(compressed)


def get_all_core_lattice_universes(lines):
    """Find all core-level 19x19 lattice universe IDs in the file."""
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


# =============================================================================
# CORE MODIFICATION
# =============================================================================

def sparsify_lattice(grid, keep_positions, water_universe='70'):
    """
    Replace all assembly positions in a 19x19 core lattice grid with water,
    EXCEPT those in keep_positions.

    keep_positions: dict mapping (fill_row, fill_col) -> universe_id
                    Universe IDs must be explicitly provided (not None).
                    Indices use MCNP fill order (row 0 = y=-9 = south).
    """
    new_grid = []
    for fill_row in range(19):
        new_row = []
        for fill_col in range(19):
            val = grid[fill_row][fill_col]
            if val in BAFFLE_UNIVERSES:
                new_row.append(val)
            elif (fill_row, fill_col) in keep_positions:
                override = keep_positions[(fill_row, fill_col)]
                if override is not None:
                    new_row.append(override)
                else:
                    new_row.append(val)
            else:
                new_row.append(water_universe)
        new_grid.append(new_row)
    return new_grid


def rebuild_lattice_lines(grid, fill_header_line):
    """
    Rebuild MCNP lattice lines from a 19x19 grid.
    fill_header_line: the original 'fill=-9:9 ...' line (kept as-is).
    """
    new_lines = [fill_header_line]
    for row in range(19):
        new_lines.append(format_fill_row(grid[row]))
    return new_lines


def find_assembly_lattice_block(lines, universe_id):
    """
    Find the complete MCNP cell card block for an assembly lattice universe.
    Returns (start_line, end_line) inclusive, or (None, None).
    """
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

    # Find end of fill data
    fill_start, fill_end = find_lattice_fill_lines(lines, universe_id)
    if fill_end is None:
        return cell_start, cell_start

    return cell_start, fill_end


def create_yflipped_assembly(lines, orig_uid, new_uid, new_cell_num):
    """
    Create a y-flipped copy of an assembly lattice universe.

    The BEAVRS input file stores lattice fills in y-inverted order relative
    to MCNP's interpretation. When an assembly is designed for the north side
    of the core but placed on the south side, its internal pin pattern
    (especially asymmetric BPRA placements) appears mirrored.

    This function creates a new assembly universe with the fill rows reversed
    (y-flipped) so the pin pattern is correct when placed on the opposite side.

    Returns a list of MCNP input lines for the new assembly definition.
    """
    grid = extract_lattice_fill(lines, orig_uid)
    if grid is None:
        return []

    # Y-flip: reverse the row order
    flipped_grid = list(reversed(grid))

    # Find the original cell card to use as template
    cell_start, cell_end = find_assembly_lattice_block(lines, orig_uid)
    if cell_start is None:
        return []

    # Get the cell definition line and modify universe and cell numbers
    cell_line = lines[cell_start]

    # Replace cell number (first number on the line)
    new_cell_line = re.sub(r'^\s*(\d+)', f'{new_cell_num}', cell_line)
    # Replace universe number
    new_cell_line = re.sub(r'u=\d+', f'u={new_uid}', new_cell_line)

    # Build the new block
    new_lines = [f'c ---- u={new_uid}: Y-FLIPPED copy of u={orig_uid} (south-side placement) ----']
    new_lines.append(new_cell_line)

    # Find the fill= header line
    fill_line_idx = None
    for i in range(cell_start, cell_end + 1):
        if 'fill=' in lines[i].lower():
            fill_line_idx = i
            break

    if fill_line_idx is not None and fill_line_idx != cell_start:
        # fill= is on a separate continuation line
        new_lines.append(lines[fill_line_idx])
    # If fill= is on the cell line itself, it's already included

    # Write flipped fill data
    for row in range(19):
        new_lines.append(format_fill_row(flipped_grid[row]))

    return new_lines


def build_flip_map(lines, loading_positions):
    """
    For each loading position, find all assembly universe variants across
    all core lattices. For asymmetric ones, prepare a mapping from
    original universe -> new flipped universe number.

    Returns:
        flip_map: dict mapping original_uid -> new_flipped_uid
        flip_blocks: list of MCNP input line blocks for the new universes
        position_variants: dict mapping position_label -> {core_lattice_uid: assembly_uid}
    """
    # Collect all assembly universe variants at each position across core lattices
    position_variants = {}  # label -> {core_uid: assembly_uid}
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
                # Check if asymmetric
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

    # Assign new universe numbers for flipped copies
    # Find the maximum existing universe number to avoid collisions
    max_uid = 0
    for line in lines:
        stripped = line.strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            continue
        matches = re.findall(r'u=(\d+)', stripped)
        for m in matches:
            max_uid = max(max_uid, int(m))

    # Also find max cell number
    max_cell = 0
    for line in lines:
        stripped = line.strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            continue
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
            print(f"  Created y-flipped u={new_uid} (cell {next_cell}) from u={orig_uid}")
        next_uid += 1
        next_cell += 1

    return flip_map, flip_blocks, position_variants


# =============================================================================
# MAIN GENERATION
# =============================================================================

def generate_loading_inputs(fullcore_path, outdir='.'):
    """Generate 9 MCNP input files for the loading sequence."""

    with open(fullcore_path, 'r') as f:
        raw = f.read().replace('\r\n', '\n')
    lines = raw.split('\n')

    # Identify all core lattice universes present in file
    present_uids = get_all_core_lattice_universes(lines)
    print(f"Found {len(present_uids)} core lattice universes: {sorted(present_uids)}")

    # Parse the reference full-core lattice (u=200) to get assembly mapping
    ref_grid = extract_lattice_fill(lines, '200')
    if ref_grid is None:
        print("ERROR: Could not parse u=200 core lattice.")
        sys.exit(1)

    # Build position maps:
    #   file_indices: for READING original universes from parsed grid
    #   mcnp_indices: for WRITING modified grid (where MCNP places assemblies)
    file_indices = {}
    mcnp_indices = {}
    original_universes = {}
    for label, col, row in LOADING_POSITIONS:
        fr_file, fc_file = pos_to_file_indices(col, row)
        fr_mcnp, fc_mcnp = pos_to_mcnp_indices(col, row)
        file_indices[label] = (fr_file, fc_file)
        mcnp_indices[label] = (fr_mcnp, fc_mcnp)
        uni = ref_grid[fr_file][fc_file]
        original_universes[label] = uni
        print(f"  {label}: file[{fr_file}][{fc_file}] = universe {uni}"
              f"  -> MCNP fill[{fr_mcnp}][{fc_mcnp}]")

    # Build y-flipped assembly universe map for asymmetric assemblies
    print("\nCreating y-flipped assembly universes for south-side placement:")
    flip_map, flip_blocks, position_variants = build_flip_map(lines, LOADING_POSITIONS)
    print(f"  {len(flip_map)} asymmetric universes need flipping")

    # Define the 9 loading cases
    # Each case: list of (position_label, assembly_at_that_position)
    # None means use the original universe from the full core
    # The SSA assembly is the J14 type placed at K15 initially, then moved to J14

    # Get the original universe IDs
    j14_uni = original_universes['J14']  # universe 431

    cases = []

    # Case 1: J14's assembly placed at K15 (SSA near detector)
    cases.append({
        'name': 'case01_K15_SSA',
        'desc': 'SSA assembly (J14 type) placed at K15',
        'loaded': {'K15': j14_uni},
        'source_at': 'K15',
    })

    # Case 2: + J15
    cases.append({
        'name': 'case02_add_J15',
        'desc': 'Add J15 assembly',
        'loaded': {'K15': j14_uni, 'J15': None},
        'source_at': 'K15',
    })

    # Case 3: + H15
    cases.append({
        'name': 'case03_add_H15',
        'desc': 'Add H15 assembly',
        'loaded': {'K15': j14_uni, 'J15': None, 'H15': None},
        'source_at': 'K15',
    })

    # Case 4: + G15
    cases.append({
        'name': 'case04_add_G15',
        'desc': 'Add G15 assembly',
        'loaded': {'K15': j14_uni, 'J15': None, 'H15': None, 'G15': None},
        'source_at': 'K15',
    })

    # Case 5: + G14
    cases.append({
        'name': 'case05_add_G14',
        'desc': 'Add G14 assembly',
        'loaded': {'K15': j14_uni, 'J15': None, 'H15': None, 'G15': None,
                   'G14': None},
        'source_at': 'K15',
    })

    # Case 6: + H14
    cases.append({
        'name': 'case06_add_H14',
        'desc': 'Add H14 assembly',
        'loaded': {'K15': j14_uni, 'J15': None, 'H15': None, 'G15': None,
                   'G14': None, 'H14': None},
        'source_at': 'K15',
    })

    # Case 7: SSA moved from K15 to J14 (K15 now empty - SSA was only parked there)
    cases.append({
        'name': 'case07_SSA_to_J14',
        'desc': 'SSA moved from K15 to J14; K15 now empty',
        'loaded': {'J15': None, 'H15': None, 'G15': None,
                   'G14': None, 'H14': None, 'J14': None},
        'source_at': 'J14',
    })

    # Case 8: + G13
    cases.append({
        'name': 'case08_add_G13',
        'desc': 'Add G13 assembly',
        'loaded': {'J15': None, 'H15': None, 'G15': None,
                   'G14': None, 'H14': None, 'J14': None, 'G13': None},
        'source_at': 'J14',
    })

    # Case 9: + H13
    cases.append({
        'name': 'case09_add_H13',
        'desc': 'Add H13 assembly',
        'loaded': {'J15': None, 'H15': None, 'G15': None,
                   'G14': None, 'H14': None, 'J14': None, 'G13': None,
                   'H13': None},
        'source_at': 'J14',
    })

    # Case 10: + J13
    cases.append({
        'name': 'case10_add_J13',
        'desc': 'Add J13 assembly',
        'loaded': {'J15': None, 'H15': None, 'G15': None,
                   'G14': None, 'H14': None, 'J14': None, 'G13': None,
                   'H13': None, 'J13': None},
        'source_at': 'J14',
    })

    os.makedirs(outdir, exist_ok=True)

    # Generate each case
    for case_num, case in enumerate(cases, 1):
        print(f"\n{'='*60}")
        print(f"Case {case_num}: {case['desc']}")
        print(f"  Loaded positions: {list(case['loaded'].keys())}")
        print(f"  Source at: {case['source_at']}")

        # Build per-core-lattice keep_positions dicts
        # Each core lattice (u=200, 201, etc.) may have different assembly
        # universe variants at the same position (no-grid, Inconel, Zircaloy).
        # Asymmetric assemblies need their y-flipped versions.
        per_lattice_keep = {}  # core_uid -> {(fr,fc): assembly_uid}

        # For the SSA override: when uni_override is set (SSA at non-home position),
        # use the SOURCE position's (J14) variants, not the TARGET position's.
        ssa_source_label = 'J14'  # SSA's home position

        for uid in sorted(present_uids):
            keep = {}
            for label, uni_override in case['loaded'].items():
                fr_mcnp, fc_mcnp = mcnp_indices[label]
                if uni_override is not None:
                    # SSA override: use J14's variant for this core lattice
                    ssa_variants = position_variants.get(ssa_source_label, {})
                    assy_uid = ssa_variants.get(uid)
                    if assy_uid is None:
                        continue
                else:
                    # Use the variant for this core lattice at this position
                    variants = position_variants.get(label, {})
                    assy_uid = variants.get(uid)
                    if assy_uid is None:
                        continue
                # Apply flip if asymmetric
                if assy_uid in flip_map:
                    assy_uid = flip_map[assy_uid]
                keep[(fr_mcnp, fc_mcnp)] = assy_uid
            per_lattice_keep[uid] = keep

        # Calculate source position
        src_label = case['source_at']
        src_col = [c for l, c, r in LOADING_POSITIONS if l == src_label][0]
        src_row = [r for l, c, r in LOADING_POSITIONS if l == src_label][0]
        src_assy_x, src_assy_y = pos_to_physical(src_col, src_row)
        src_x = src_assy_x + SOURCE_X_LOCAL
        src_y = src_assy_y + SOURCE_Y_LOCAL
        src_z = Z_MIDPLANE
        print(f"  Source position: ({src_x:.3f}, {src_y:.3f}, {src_z:.3f}) cm")

        # Work on a copy of the input lines
        output_lines = list(lines)

        # --- Modify title ---
        output_lines[0] = (f"BEAVRS PWR - Loading Sequence {case['name']}: "
                           f"{case['desc']}")

        # --- Modify all core lattice fills ---
        for uid in sorted(present_uids):
            grid = extract_lattice_fill(output_lines, uid)
            if grid is None:
                continue

            # Apply sparsification with per-lattice keep positions
            keep_positions = per_lattice_keep.get(uid, {})
            new_grid = sparsify_lattice(grid, keep_positions)

            # Find the fill lines in the output
            fill_start, fill_end = find_lattice_fill_lines(output_lines, uid)
            if fill_start is None:
                continue

            # Get the header line
            header_line = output_lines[fill_start]
            if 'fill=' not in header_line.lower():
                # fill_start points to the first data line (fill= is on cell card above)
                data_lines = []
                for row in range(19):
                    data_lines.append(format_fill_row(new_grid[row]))
                output_lines[fill_start:fill_end + 1] = data_lines
            else:
                # fill= header + data on subsequent lines
                fill_match = re.search(
                    r'(.*fill\s*=\s*-?\d+:\d+\s+-?\d+:\d+\s+-?\d+:\d+)\s*(.*)',
                    header_line, re.IGNORECASE)
                if fill_match:
                    new_header = fill_match.group(1)
                    data_lines = [new_header]
                    for row in range(19):
                        data_lines.append(format_fill_row(new_grid[row]))
                    output_lines[fill_start:fill_end + 1] = data_lines
                else:
                    # Fallback: just replace the data lines
                    data_lines = []
                    for row in range(19):
                        data_lines.append(format_fill_row(new_grid[row]))
                    output_lines[fill_start + 1:fill_end + 1] = data_lines

        # --- Update SDEF source position ---
        # Find the sdef and si2 lines
        for i, line in enumerate(output_lines):
            stripped = line.strip().lower()
            if stripped.startswith('si2'):
                # Replace with single source position
                output_lines[i] = (f'si2  L   {src_x:.3f}  {src_y:.3f}  {src_z:.3f}'
                                   f'    $ Cf-252 in GT pin(11,8) of SSA at {src_label}')
                break

        # Update sp2 for single position
        for i, line in enumerate(output_lines):
            stripped = line.strip().lower()
            if stripped.startswith('sp2'):
                output_lines[i] = f'sp2      1.0'
                break

        # Remove axial/radial sampling (source is a point at midplane)
        # Find and update the sdef line itself
        for i, line in enumerate(output_lines):
            stripped = line.strip().lower()
            if stripped.startswith('sdef'):
                output_lines[i] = f'sdef erg=d1 pos=d2'
                break

        # Remove the ext/rad distribution lines (si3, sp3, si4, sp4)
        remove_prefixes = ['si3', 'sp3', 'si4', 'sp4']
        indices_to_remove = []
        for i, line in enumerate(output_lines):
            stripped = line.strip().lower()
            for prefix in remove_prefixes:
                if stripped.startswith(prefix):
                    indices_to_remove.append(i)
                    break
        for idx in sorted(indices_to_remove, reverse=True):
            output_lines[idx] = f'c  (removed - point source) {output_lines[idx].strip()}'

        # --- Update tally to use only 9902 (south SRD) ---
        for i, line in enumerate(output_lines):
            stripped = line.strip()
            if stripped.startswith('F4:n') and '9901' in stripped:
                output_lines[i] = 'F4:n  9902           $ south SRD flux (thermal bin * 0.7 = cps)'
            elif stripped.startswith('F14:n') and '9901' in stripped:
                output_lines[i] = 'F14:n  9902          $ south SRD U-235 fission rate'
            elif stripped.startswith('F24:n') and '9901' in stripped:
                output_lines[i] = 'F24:n  9902          $ south SRD energy spectrum'

        # --- WWG reference point ---
        # Base input already has XYZ mesh with REF= 0.0 -245.0 220.0 (south SRD)
        # No modification needed

        # --- Insert y-flipped assembly definitions ---
        # Must go in the CELL CARDS section, before the blank line that
        # separates cells from surfaces. CRITICAL: no blank lines between
        # flipped cell blocks, as MCNP interprets blank lines as section separators.
        if flip_blocks:
            # Find the first truly blank line (cell/surface separator)
            insert_marker = None
            for i, line in enumerate(output_lines):
                if line.strip() == '' and i > 100:  # skip any early blank lines
                    # Verify this is the cell/surface separator by checking
                    # that the next non-blank line mentions surfaces
                    for j in range(i + 1, min(i + 5, len(output_lines))):
                        if 'SURFACE' in output_lines[j].upper():
                            insert_marker = i
                            break
                    if insert_marker is not None:
                        break

            if insert_marker is not None:
                flip_lines = ['c =============================================================================',
                              'c  Y-FLIPPED ASSEMBLY LATTICES (for south-side placement)',
                              'c =============================================================================']
                for block in flip_blocks:
                    flip_lines.extend(block)
                # No trailing blank line - the existing separator blank line follows
                output_lines[insert_marker:insert_marker] = flip_lines

        # --- Write output ---
        output_name = f"BEAVRS_validation_case{case_num:02d}.i"
        output_path = os.path.join(outdir, output_name)

        with open(output_path, 'w') as f:
            f.write('\n'.join(output_lines))

        n_loaded = len(case['loaded'])
        print(f"  Output: {output_path}")
        print(f"  {n_loaded} assemblies loaded, {193 - n_loaded} replaced with water")

    print(f"\n{'='*60}")
    print(f"Generated {len(cases)} input files in {outdir}/")
    print(f"\nCf-252 source: {CF252_MASS_UG} ug -> {CF252_NEUTRON_RATE:.4e} n/s")
    print(f"Post-processing: multiply F4 thermal flux by source strength")
    print(f"  and 0.7 cps/nv to get absolute count rate.")
    print(f"  cps = F4_thermal * {CF252_NEUTRON_RATE:.4e} * 0.7")


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        print("\nUsage: python generate_loading_sequence.py <fullcore_input> [--outdir <dir>]")
        sys.exit(1)

    fullcore_path = sys.argv[1]
    if not os.path.exists(fullcore_path):
        print(f"ERROR: File '{fullcore_path}' not found.")
        sys.exit(1)

    outdir = '.'
    if '--outdir' in sys.argv:
        idx = sys.argv.index('--outdir')
        if idx + 1 < len(sys.argv):
            outdir = sys.argv[idx + 1]

    generate_loading_inputs(fullcore_path, outdir=outdir)


if __name__ == '__main__':
    main()
