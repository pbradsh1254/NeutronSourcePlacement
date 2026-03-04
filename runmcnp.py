import os
import subprocess
from pathlib import Path

import yaml

# Try to use a Windows file-picker for "upload/select"
try:
    import tkinter as tk
    from tkinter import filedialog, messagebox
    TK_AVAILABLE = True
except Exception:
    TK_AVAILABLE = False

SOURCE_START = "c --- PY_SOURCE_BLOCK_START ---"
SOURCE_END   = "c --- PY_SOURCE_BLOCK_END ---"


def pick_yaml_file() -> Path:
    """
    Opens a file dialog to select a YAML config file.
    Falls back to asking for a path if tkinter isn't available.
    """
    if TK_AVAILABLE:
        root = tk.Tk()
        root.withdraw()
        root.attributes("-topmost", True)

        path = filedialog.askopenfilename(
            title="Select your MCNP YAML input file",
            filetypes=[("YAML files", "*.yaml *.yml"), ("All files", "*.*")]
        )
        root.destroy()

        if not path:
            raise SystemExit("No YAML file selected. Exiting.")
        return Path(path)

    # Fallback: command-line prompt
    p = input("Enter path to YAML file (e.g., C:\\Users\\908Sh\\Desktop\\mcnp_input.yaml): ").strip().strip('"')
    if not p:
        raise SystemExit("No YAML file provided. Exiting.")
    return Path(p)


def build_source_block(sources: list[dict]) -> str:
    """
    Builds an MCNP SDEF block with discrete point sources:
      SDEF PAR=n POS=d1
      SI1 L x1 y1 z1 x2 y2 z2 ...
      SP1   w1 w2 ...
    YAML expects each source to have: x, y, z, strength
    """
    if not sources:
        raise ValueError("YAML 'sources' list is empty.")

    strengths = [float(s["strength"]) for s in sources]
    total = sum(strengths)
    if total <= 0:
        raise ValueError("Sum of source strengths must be > 0.")

    weights = [w / total for w in strengths]

    coords = []
    for s in sources:
        coords.extend([float(s["x"]), float(s["y"]), float(s["z"])])

    lines = []
    lines.append("c --- injected source block ---")
    lines.append("SDEF PAR=n POS=d1")
    lines.append("SI1 L")

    for i in range(0, len(coords), 6):
        lines.append("     " + " ".join(f"{v:.6g}" for v in coords[i:i+6]))

    lines.append("SP1")
    for i in range(0, len(weights), 8):
        lines.append("     " + " ".join(f"{v:.6g}" for v in weights[i:i+8]))

    lines.append("c --- end injected source block ---\n")
    return "\n".join(lines)


def inject_source(template_text: str, source_block: str) -> str:
    start = template_text.find(SOURCE_START)
    end = template_text.find(SOURCE_END)
    if start == -1 or end == -1 or end < start:
        raise RuntimeError(
            "Source markers not found (or misordered) in template input.\n"
            f"Add these lines to your template:\n{SOURCE_START}\n...\n{SOURCE_END}"
        )

    return (
        template_text[: start + len(SOURCE_START)] +
        "\n" + source_block +
        template_text[end:]
    )


def main():
    print("\n=== MCNP YAML Runner ===\n")
    print("Select (upload) your YAML input file...\n")

    yaml_path = pick_yaml_file()
    if not yaml_path.exists():
        raise SystemExit(f"YAML file not found: {yaml_path}")

    cfg = yaml.safe_load(yaml_path.read_text(encoding="utf-8"))

    # Expected YAML structure:
    # mcnp:
    #   exe: "mcnp6" OR "C:\\MCNP6\\bin\\mcnp6.exe"
    #   template_input: "beavrs_template.i"
    #   output_input: "beavrs_run.i"
    #   workdir: "."
    # sources:
    #   - {x: 1, y: 2, z: 3, strength: 1.0}
    mcnp_cfg = cfg.get("mcnp", {})
    sources = cfg.get("sources", [])

    mcnp_exe = mcnp_cfg.get("exe", "mcnp6")
    template_input = Path(mcnp_cfg.get("template_input", "beavrs_template.i"))
    output_input = Path(mcnp_cfg.get("output_input", "beavrs_run.i"))
    workdir = Path(mcnp_cfg.get("workdir", "."))

    # If paths in YAML are relative, resolve them relative to the YAML file location
    base = yaml_path.parent
    if not template_input.is_absolute():
        template_input = (base / template_input).resolve()
    if not output_input.is_absolute():
        output_input = (base / output_input).resolve()
    if not workdir.is_absolute():
        workdir = (base / workdir).resolve()

    if not template_input.exists():
        raise SystemExit(
            f"Template input not found:\n  {template_input}\n"
            "Fix 'template_input' in the YAML or move the file."
        )

    # Build new MCNP input
    template_text = template_input.read_text(encoding="utf-8", errors="ignore")
    source_block = build_source_block(sources)
    new_input_text = inject_source(template_text, source_block)
    output_input.write_text(new_input_text, encoding="utf-8")

    print(f"Wrote MCNP input:\n  {output_input}")
    print(f"Running MCNP in:\n  {workdir}\n")
    print(f"Command:\n  {mcnp_exe} i={output_input.name}\n")

    # Run MCNP (in workdir). Copy input there if needed.
    workdir.mkdir(parents=True, exist_ok=True)
    if output_input.parent != workdir:
        # Ensure MCNP sees the input in the working directory
        dst = workdir / output_input.name
        dst.write_text(output_input.read_text(encoding="utf-8"), encoding="utf-8")
        input_name = dst.name
    else:
        input_name = output_input.name

    result = subprocess.run([mcnp_exe, f"i={input_name}"], cwd=str(workdir))
    print("\nMCNP finished with return code:", result.returncode)


if __name__ == "__main__":
    main()
