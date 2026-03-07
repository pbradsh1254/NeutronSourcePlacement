#!/usr/bin/env python3
"""
BEAVRS Sparse Core Generator
=============================
Generates MCNP input files containing only user-specified assembly positions
from the BEAVRS full-core PWR benchmark model.

Usage:
    python beavrs_sparse_core.py <fullcore_input> <position1> <position2> [position3 ...]

Example:
    python beavrs_sparse_core.py BEAVRS_fullcore.i H3 H13
    python beavrs_sparse_core.py BEAVRS_fullcore.i H3 H13 N8 C8

Output:
    BEAVRS_H3_H13.i  (or BEAVRS_H3_H13_N8_C8.i for more positions)

Assembly positions use BEAVRS convention: LETTER + NUMBER
  - Letter = column (R,P,N,M,L,K,J,H,G,F,E,D,C,B,A → columns 1-15)
  - Number = row (1-15)
  - Example: H3 = column H (col 8), row 3

The output retains:
  - All pin cell, assembly lattice, baffle/reflector, and structural universes
  - Support plate, nozzle, and lower core structures
  - Everything outside the baffle (barrel, downcomer, RPV, detectors)
  - Assemblies ONLY at the specified positions (rest replaced with water)
  - All surfaces, materials, and run control cards
"""

import sys
import re
import os
import copy


# =============================================================================
# BEAVRS COORDINATE SYSTEM
# =============================================================================
# Column letters (left to right = col 1 to 15)
COL_LETTERS = ['R', 'P', 'N', 'M', 'L', 'K', 'J', 'H', 'G', 'F', 'E', 'D', 'C', 'B', 'A']

# Mapping from letter to column number
LETTER_TO_COL = {letter: i + 1 for i, letter in enumerate(COL_LETTERS)}

# Baffle/reflector/outside universe IDs (not assembly positions)
BAFFLE_UNIVERSES = {'81', '82', '83', '84', '85', '86', '87', '88', '89',
                    '91', '92', '93', '99'}

# Water universe used to replace empty assembly positions
WATER_UNIVERSE = '70'

# Core lattice universes where structural elements fill ALL positions uniformly
STRUCTURAL_LATTICES = {'270', '280', '282'}

# Known core-level 19x19 lattice universe IDs that contain assembly-specific fills.
CORE_LATTICE_UIDS = {
    # Active fuel + grid regions (Section 12)
    '200', '201',
    # BPRA lower cap regions
    '283', '284', '285',
    # BPRA upper axial regions (Section 13)
    '287', '288', '289', '290', '291', '292', '293', '294',
    # RCCA regions
    '701', '702', '703', '704', '705', '713',
}


def parse_position(pos_str):
    """
    Parse a BEAVRS assembly position string like 'H3' into (col, row).
    Returns (col_number, row_number) both 1-indexed, or raises ValueError.
    """
    pos_str = pos_str.strip().upper()
    if len(pos_str) < 2:
        raise ValueError(f"Invalid position '{pos_str}': too short")

    letter = pos_str[0]
    row_str = pos_str[1:]

    if letter not in LETTER_TO_COL:
        raise ValueError(
            f"Invalid column letter '{letter}' in position '{pos_str}'. "
            f"Valid letters: {', '.join(COL_LETTERS)}"
        )

    try:
        row = int(row_str)
    except ValueError:
        raise ValueError(f"Invalid row number '{row_str}' in position '{pos_str}'")

    if row < 1 or row > 15:
        raise ValueError(
            f"Row {row} out of range in position '{pos_str}'. Valid rows: 1-15"
        )

    col = LETTER_TO_COL[letter]
    return col, row


def pos_to_lattice_indices(col, row):
    """
    Convert BEAVRS core position (col, row) to 19x19 lattice indices.
    """
    x = col - 8      # col 1 → x=-7, col 8 → x=0, col 15 → x=+7
    y = 8 - row       # row 1 → y=+7, row 8 → y=0, row 15 → y=-7

    # In the fill array: row 0 = y=+9 (top), so fill_row = 9 - y
    fill_row = 9 - y   # 0-indexed row in the 19-row fill
    fill_col = x + 9   # 0-indexed column in the 19-col fill

    return fill_row, fill_col


def get_valid_positions(fullcore_lines):
    """
    Parse the u=200 core lattice from the full core file to determine
    all 193 valid assembly positions.
    """
    # Find the u=200 lattice fill
    lattice_grid = extract_lattice_fill(fullcore_lines, '200')
    if lattice_grid is None:
        print("ERROR: Could not find core lattice u=200 in the full core file.")
        sys.exit(1)

    valid = set()
    for fill_row in range(19):
        for fill_col in range(19):
            val = lattice_grid[fill_row][fill_col]
            if val not in BAFFLE_UNIVERSES:
                # Convert back to BEAVRS position
                y = 9 - fill_row
                x = fill_col - 9
                core_row = 8 - y
                core_col = x + 8
                if 1 <= core_row <= 15 and 1 <= core_col <= 15:
                    label = COL_LETTERS[core_col - 1] + str(core_row)
                    valid.add(label)

    return valid


def expand_fill_tokens(tokens):
    """
    Expand MCNP shorthand notation (e.g., '18R', '4R') in a list of tokens.
    nR means repeat the previous value n more times.
    """
    expanded = []
    for t in tokens:
        m = re.match(r'^(\d+)[Rr]$', t)
        if m:
            count = int(m.group(1))
            if not expanded:
                raise ValueError(f"nR notation '{t}' with no preceding value")
            expanded.extend([expanded[-1]] * count)
        else:
            expanded.append(t)
    return expanded


def compress_fill_tokens(values):
    """
    Compress a list of fill values back into MCNP shorthand using nR notation.
    """
    if not values:
        return []

    compressed = [values[0]]
    repeat_count = 0

    for i in range(1, len(values)):
        if values[i] == values[i - 1]:
            repeat_count += 1
        else:
            if repeat_count > 0:
                compressed.append(f'{repeat_count}R')
                repeat_count = 0
            compressed.append(values[i])

    if repeat_count > 0:
        compressed.append(f'{repeat_count}R')

    return compressed


def extract_lattice_fill(lines, universe_id):
    """
    Find and extract a 19x19 lattice fill array for the given universe ID.
    Returns a 19x19 list of lists with universe strings, or None if not found.
    Also returns the start and end line indices.
    """
    # Find the lattice cell definition line: "... lat=1 u=<id> ..."
    start_line = None
    for i, line in enumerate(lines):
        stripped = line.strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            continue
        # Match lattice cell with specific universe
        if f'u={universe_id}' in stripped and 'lat=1' in stripped:
            start_line = i
            break

    if start_line is None:
        return None

    # Find the "fill=-9:9 -9:9 0:0" line
    fill_line = None
    for i in range(start_line, min(start_line + 5, len(lines))):
        if 'fill=' in lines[i].lower():
            fill_line = i
            break

    if fill_line is None:
        return None

    # Collect all fill data tokens from subsequent lines until we have 19*19=361 values
    all_tokens = []
    data_start = fill_line + 1
    current = data_start

    while len(expand_fill_tokens(all_tokens)) < 361 and current < len(lines):
        line = lines[current].strip()
        # Skip comment lines
        if line.startswith('c') or line.startswith('C'):
            current += 1
            continue
        # Stop if we hit a blank line or a new cell definition
        if not line:
            current += 1
            continue
        # Remove inline comments
        dollar_pos = line.find('$')
        if dollar_pos >= 0:
            line = line[:dollar_pos].strip()
        if not line:
            current += 1
            continue

        tokens = line.split()
        all_tokens.extend(tokens)
        current += 1

    # Expand the nR notation
    expanded = expand_fill_tokens(all_tokens)

    if len(expanded) < 361:
        print(f"WARNING: Lattice u={universe_id} has {len(expanded)} values (expected 361)")
        return None

    # Reshape into 19x19 grid
    grid = []
    for row in range(19):
        grid.append(expanded[row * 19:(row + 1) * 19])

    return grid


def find_lattice_fill_lines(lines, universe_id):
    """
    Find the line range of a lattice fill array in the input file.
    Returns (fill_data_start, fill_data_end) line indices, or (None, None).
    fill_data_start is the first line of fill data (after "fill=-9:9 -9:9 0:0").
    fill_data_end is the last line of fill data (inclusive).
    """
    start_line = None
    for i, line in enumerate(lines):
        stripped = line.strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            continue
        if f'u={universe_id}' in stripped and 'lat=1' in stripped:
            start_line = i
            break

    if start_line is None:
        return None, None

    fill_line = None
    for i in range(start_line, min(start_line + 5, len(lines))):
        if 'fill=' in lines[i].lower():
            fill_line = i
            break

    if fill_line is None:
        return None, None

    data_start = fill_line + 1
    current = data_start
    token_count = 0

    while token_count < 361 and current < len(lines):
        line = lines[current].strip()
        if line.startswith('c') or line.startswith('C'):
            current += 1
            continue
        if not line:
            current += 1
            continue
        dollar_pos = line.find('$')
        clean = line[:dollar_pos].strip() if dollar_pos >= 0 else line
        if not clean:
            current += 1
            continue

        tokens = clean.split()
        for t in tokens:
            m = re.match(r'^(\d+)[Rr]$', t)
            if m:
                token_count += int(m.group(1))
            else:
                token_count += 1

        current += 1

    return data_start, current - 1


def format_lattice_row(values):
    """
    Format a row of 19 lattice fill values with proper MCNP formatting.
    Uses nR compression and right-justified alignment.
    """
    compressed = compress_fill_tokens(values)
    return '     ' + ' '.join(compressed)


def get_all_core_lattice_universes(lines):
    """
    Find all core lattice universe IDs (19x19 arrays) in the full core file.
    Returns a list of universe ID strings.
    """
    universes = []
    for line in lines:
        stripped = line.strip()
        if stripped.startswith('c') or stripped.startswith('C'):
            continue
        # Match: cell# material density surfaces lat=1 u=XXX imp:n=1
        if 'lat=1' in stripped:
            m = re.search(r'u=(\d+)', stripped)
            if m:
                universes.append(m.group(1))
    return universes


def sparsify_lattice(grid, keep_positions_lattice, water_universe='70'):
    """
    Replace assembly positions NOT in keep_positions_lattice with water_universe.
    keep_positions_lattice is a set of (fill_row, fill_col) tuples.

    Returns a new 19x19 grid.
    """
    new_grid = []
    for fill_row in range(19):
        new_row = []
        for fill_col in range(19):
            val = grid[fill_row][fill_col]
            if val in BAFFLE_UNIVERSES:
                # Keep baffle/reflector/outside as-is
                new_row.append(val)
            elif (fill_row, fill_col) in keep_positions_lattice:
                # Keep selected assembly position as-is
                new_row.append(val)
            else:
                # Replace with water
                new_row.append(water_universe)
        new_grid.append(new_row)
    return new_grid


def generate_sparse_core(fullcore_path, positions, outdir='.'):
    """
    Main function: read the full core file, sparsify core lattices,
    and write the output file.
    """
    # Read the full core file
    with open(fullcore_path, 'r') as f:
        raw = f.read()

    # Normalize line endings
    raw = raw.replace('\r\n', '\n').replace('\r', '\n')
    lines = raw.split('\n')

    # Validate positions
    valid_positions = get_valid_positions(lines)
    print(f"Full core has {len(valid_positions)} valid assembly positions.")

    requested = []
    for pos_str in positions:
        try:
            col, row = parse_position(pos_str)
        except ValueError as e:
            print(f"ERROR: {e}")
            sys.exit(1)

        label = pos_str.strip().upper()
        if label not in valid_positions:
            print(f"ERROR: Position '{label}' is not a valid BEAVRS assembly location.")
            print(f"  Column {COL_LETTERS[col-1]} (col {col}), Row {row} is outside the core map.")
            print(f"  Valid positions include: {', '.join(sorted(valid_positions)[:20])}...")
            sys.exit(1)

        requested.append(label)

    if not requested:
        print("ERROR: No assembly positions specified.")
        sys.exit(1)

    # Remove duplicates while preserving order
    seen = set()
    unique_requested = []
    for r in requested:
        if r not in seen:
            seen.add(r)
            unique_requested.append(r)
    requested = unique_requested

    print(f"Generating sparse core with assemblies at: {', '.join(requested)}")

    # Convert requested positions to lattice (fill_row, fill_col) indices
    keep_lattice_positions = set()
    for pos_str in requested:
        col, row = parse_position(pos_str)
        fill_row, fill_col = pos_to_lattice_indices(col, row)
        keep_lattice_positions.add((fill_row, fill_col))

    # Find all core lattice universes in the file
    all_lattice_uids = get_all_core_lattice_universes(lines)
    print(f"Found {len(all_lattice_uids)} total lattice universe definitions in the full core file.")

    # Only modify the known core-level 19x19 lattices
    core_lattice_uids = [uid for uid in CORE_LATTICE_UIDS
                         if extract_lattice_fill(lines, uid) is not None]

    print(f"Found {len(core_lattice_uids)} core-level lattices to sparsify.")

    # For each 19x19 core lattice, decide whether to sparsify
    replacements = {}  # uid -> new grid lines
    for uid in core_lattice_uids:
        grid = extract_lattice_fill(lines, uid)
        if grid is None:
            continue

        # Check if this lattice actually has assembly-specific content
        # (i.e., not all positions are the same universe)
        inner_vals = set()
        for fr in range(19):
            for fc in range(19):
                v = grid[fr][fc]
                if v not in BAFFLE_UNIVERSES:
                    inner_vals.add(v)

        if len(inner_vals) <= 1 and WATER_UNIVERSE in inner_vals:
            # Already all-water, skip
            continue

        # Sparsify this lattice
        new_grid = sparsify_lattice(grid, keep_lattice_positions)

        # Generate new fill lines
        new_fill_lines = []
        for row_vals in new_grid:
            new_fill_lines.append(format_lattice_row(row_vals))

        replacements[uid] = new_fill_lines

    print(f"Sparsified {len(replacements)} core lattices.")

    # Now rebuild the output file by replacing lattice fill sections
    output_lines = []
    skip_until = -1

    for i, line in enumerate(lines):
        if i <= skip_until:
            continue

        # Check if this line starts a lattice cell that we're replacing
        replaced = False
        for uid, new_fill in replacements.items():
            stripped = line.strip()
            if stripped.startswith('c') or stripped.startswith('C'):
                break
            if f'u={uid}' in stripped and 'lat=1' in stripped:
                # Found a lattice we need to replace
                data_start, data_end = find_lattice_fill_lines(lines, uid)
                if data_start is not None:
                    # Output the cell definition and fill= line(s)
                    for j in range(i, data_start):
                        output_lines.append(lines[j])

                    # Output the new fill data
                    for fl in new_fill:
                        output_lines.append(fl)

                    skip_until = data_end
                    replaced = True
                    break

        if not replaced:
            output_lines.append(line)

    # Update the title line
    pos_label = '_'.join(requested)
    new_title = f"BEAVRS PWR Core - Sparse: {', '.join(requested)} assemblies"
    if output_lines:
        output_lines[0] = new_title

    # Update ksrc to point to the first loaded assembly position
    first_col, first_row = parse_position(requested[0])
    # Assembly center coordinates: pitch = 21.50364 cm
    pitch = 21.50364
    first_x = (first_col - 8) * pitch
    first_y = (8 - first_row) * pitch
    fuel_midpoint_z = (36.748 + 402.508) / 2.0  # midpoint of active fuel

    # Find and update ksrc line
    for i, line in enumerate(output_lines):
        if line.strip().lower().startswith('ksrc'):
            # Build new ksrc with source points at each loaded assembly
            ksrc_lines = ['ksrc']
            for pos_str in requested:
                pc, pr = parse_position(pos_str)
                cx = (pc - 8) * pitch
                cy = (8 - pr) * pitch
                ksrc_lines.append(f'      {cx:.3f}  {cy:.3f}  {fuel_midpoint_z:.3f}')
                ksrc_lines.append(f'      {cx + 0.63:.3f}  {cy:.3f}  {fuel_midpoint_z:.3f}')
                ksrc_lines.append(f'      {cx - 0.63:.3f}  {cy:.3f}  {fuel_midpoint_z:.3f}')

            # Replace ksrc and its continuation lines
            # First, find how many continuation lines follow ksrc
            j = i + 1
            while j < len(output_lines):
                next_stripped = output_lines[j].strip()
                # Continuation lines start with whitespace or numbers (source points)
                if next_stripped and (next_stripped[0].isdigit() or next_stripped[0] == '-'):
                    j += 1
                elif next_stripped.startswith('0.') or next_stripped.startswith('-0.'):
                    j += 1
                else:
                    break

            # Replace lines i through j-1 with new ksrc
            output_lines[i:j] = ksrc_lines
            break

    # Generate output filename
    output_name = f"BEAVRS_{pos_label}.i"
    os.makedirs(outdir, exist_ok=True)
    output_path = os.path.join(outdir, output_name)

    # Write output
    with open(output_path, 'w') as f:
        f.write('\n'.join(output_lines))

    print(f"\nOutput written to: {output_path}")
    print(f"  - {len(requested)} assembly position(s) loaded: {', '.join(requested)}")
    print(f"  - {193 - len(requested)} positions replaced with water")
    print(f"  - ksrc updated with source points at loaded assemblies")

    return output_path


def print_core_map():
    """Print the BEAVRS core map showing valid assembly positions."""
    print("\nBEAVRS Core Assembly Map (15x15 grid, 193 positions):")
    print("Columns: R  P  N  M  L  K  J  H  G  F  E  D  C  B  A")
    print("         1  2  3  4  5  6  7  8  9  10 11 12 13 14 15")
    print()

    # The valid position shape (from BEAVRS benchmark):
    # Row 1:  . . . . . 6  7  8  9  . . . . . .   (R6-R9... actually asymmetric)
    # This would require the actual valid position set. For now, just note the convention.
    print("Use format: <column_letter><row_number>")
    print("Examples: H3, H13, N8, C8, E5, K10")
    print()


def main():
    if len(sys.argv) < 2 or (len(sys.argv) == 2 and sys.argv[1] not in ('--list', '-l')):
        print(__doc__)
        print("\nUsage: python beavrs_sparse_core.py <fullcore_input> <pos1> <pos2> [pos3 ...]")
        print("       python beavrs_sparse_core.py <fullcore_input> --list")
        print("       python beavrs_sparse_core.py <fullcore_input> --outdir <dir> <pos1> <pos2> ...")
        print("\nExample:")
        print("  python beavrs_sparse_core.py BEAVRS_fullcore.i H3 H13")
        print("  python beavrs_sparse_core.py BEAVRS_fullcore.i H3 H13 N8 C8 E5 K10")
        print("  python beavrs_sparse_core.py BEAVRS_fullcore.i --list")
        print_core_map()
        sys.exit(1)

    # Parse arguments
    fullcore_path = sys.argv[1]

    if not os.path.exists(fullcore_path):
        print(f"ERROR: Full core file '{fullcore_path}' not found.")
        sys.exit(1)

    # Handle --list flag
    args = sys.argv[2:]
    if '--list' in args or '-l' in args:
        with open(fullcore_path, 'r') as f:
            raw = f.read().replace('\r\n', '\n')
        lines = raw.split('\n')
        valid = get_valid_positions(lines)
        print(f"\nValid BEAVRS assembly positions ({len(valid)} total):")
        # Print in a nice grid, grouped by row
        for row in range(1, 16):
            row_positions = sorted(
                [p for p in valid if re.match(r'^[A-Z]' + str(row) + r'$', p)],
                key=lambda p: LETTER_TO_COL.get(p[0], 0)
            )
            if row_positions:
                print(f"  Row {row:2d}: {', '.join(row_positions)}")
        sys.exit(0)

    # Handle --outdir flag
    outdir = '.'
    positions = []
    i = 0
    while i < len(args):
        if args[i] in ('--outdir', '-o') and i + 1 < len(args):
            outdir = args[i + 1]
            i += 2
        else:
            positions.append(args[i])
            i += 1

    if not positions:
        print("ERROR: No assembly positions specified.")
        print("Usage: python beavrs_sparse_core.py <fullcore_input> <pos1> <pos2> [pos3 ...]")
        sys.exit(1)

    generate_sparse_core(fullcore_path, positions, outdir=outdir)


if __name__ == '__main__':
    main()
