"""Register posim in this project's macOS or Linux virtual environment.

Use .venv/bin/python3 support/register_posim.py after building the engine.
The paths in the generated kernel.json belong to this one checkout.
"""
import json
import os
from pathlib import Path
import sys


def main():
    root = Path(__file__).resolve().parents[1]
    venv = root / ".venv"
    python = venv / "bin/python3"
    adapter = root / ".upstream/jupyter"
    engine = root / ".upstream/target/release/posim"
    target = venv / "share/jupyter/kernels/posim/kernel.json"
    if sys.platform not in ("darwin", "linux") or sys.prefix == sys.base_prefix or (
            Path(sys.prefix).resolve() != venv or not python.is_file()):
        sys.exit("Use .venv/bin/python3 on macOS or Linux in this project.")
    if target.resolve() != target:
        sys.exit("Refusing to install through a redirected kernel directory.")
    if not (engine.is_file() and os.access(engine, os.X_OK)):
        sys.exit("Build .upstream/target/release/posim first.")
    if not (adapter / "posim_kernel/__main__.py").is_file():
        sys.exit("Check the jupyter folder in the pinned rustSolveIt checkout.")
    from jupyter_client.kernelspec import KernelSpecManager

    # The local launcher in support/src/notebook.rs performs this same
    # substitution. Keep the upstream interrupt mode and trailing arguments.
    spec = json.loads((adapter / "kernelspec/kernel.json").read_text(encoding="utf-8"))
    if (spec["argv"][1:3] != ["-m", "posim_kernel"]
            or spec["display_name"] != "posim (physical_object)" or spec["language"] != "posim"):
        sys.exit("Unexpected upstream kernel specification. Check the selected revision.")
    wrapper = json.loads((root / "support/c3/kernel.json").read_text(encoding="utf-8"))
    spec["argv"][:3] = [str(python), "-c", wrapper["argv"][2]]
    spec["env"] = {"POSIM_BIN": str(engine), "PYTHONPATH": str(adapter), "PYTHONUTF8": "1"}
    previous = KernelSpecManager().find_kernel_specs().get("posim")
    if previous and Path(previous).resolve() != target.parent:
        sys.exit("A different posim installation is visible. No files changed.")
    if target.exists():
        if json.loads(target.read_text(encoding="utf-8")) != spec:
            sys.exit("The existing project registration differs. No files changed.")
    else:
        target.parent.mkdir(parents=True, exist_ok=True)
        with target.open("x", encoding="utf-8") as stream:
            json.dump(spec, stream, indent=2, ensure_ascii=False)
            stream.write("\n")
    result = KernelSpecManager().get_kernel_spec("posim")
    if (Path(result.resource_dir).resolve() != target.parent or result.argv != spec["argv"]
            or result.env != spec["env"] or result.language != "posim"
            or result.display_name != spec["display_name"]):
        sys.exit("The project kernel was not resolved as expected.")
    print("PASS  posim (physical_object) is available in this project's .venv")


if __name__ == "__main__":
    main()
