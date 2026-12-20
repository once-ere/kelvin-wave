r"""Register the project's posim kernel for JupyterLab in this checkout's .venv.

Run from the repository root with .\.venv\Scripts\python.exe. The generated
kernel.json contains local absolute paths. Never copy it to another machine.
"""
import json
import os
from pathlib import Path
import sys


ROOT = Path(__file__).resolve().parents[2]
VENV = ROOT / ".venv"
PYTHON = VENV / "Scripts/python.exe"
ADAPTER = ROOT / ".upstream/jupyter"
ENGINE = ROOT / ".upstream/target/release/posim.exe"
KERNEL = VENV / "share/jupyter/kernels/posim/kernel.json"


def main():
    if (os.name != "nt" or Path(sys.prefix).resolve() != VENV.resolve()
            or sys.prefix == sys.base_prefix or not PYTHON.is_file()):
        sys.exit(r"Use this checkout's .\.venv\Scripts\python.exe on Windows.")
    if not VENV.resolve().is_relative_to(ROOT) or KERNEL.resolve() != KERNEL:
        sys.exit("Refusing to install through a redirected project or kernel directory.")
    for item in (ENGINE, ADAPTER / "posim_kernel/__main__.py"):
        if not item.is_file():
            sys.exit(f"Missing {item.name}. Complete the Windows posim build first.")
    from jupyter_client.kernelspec import KernelSpecManager

    # Use the existing Windows adapter, including its explicit shutdown.
    # Jupyter may be started from a shell with no activated environment.
    # Pin both the absolute interpreter and the compiled calculator.
    template = ROOT / "support/c3/kernel.json"
    spec = json.loads(template.read_text(encoding="utf-8"))
    spec["argv"][0] = str(PYTHON)
    spec["env"] = {"POSIM_BIN": str(ENGINE), "PYTHONPATH": str(ADAPTER), "PYTHONUTF8": "1"}
    manager = KernelSpecManager()
    previous = manager.find_kernel_specs().get("posim")
    if previous and Path(previous).resolve() != KERNEL.parent:
        sys.exit("A different posim installation is visible. No files changed.")
    if KERNEL.exists():
        if json.loads(KERNEL.read_text(encoding="utf-8")) != spec:
            sys.exit("The existing project registration differs. No files changed.")
    else:
        KERNEL.parent.mkdir(parents=True, exist_ok=True)
        # Exclusive creation protects a spec created by another session.
        with KERNEL.open("x", encoding="utf-8", newline="\n") as stream:
            json.dump(spec, stream, indent=2, ensure_ascii=False)
            stream.write("\n")
    active = KernelSpecManager().get_kernel_spec("posim")
    if (Path(active.resource_dir).resolve() != KERNEL.parent
            or active.argv != spec["argv"] or active.env != spec["env"]
            or active.language != "posim" or active.display_name != spec["display_name"]):
        sys.exit("The project kernel was not resolved as expected.")
    print("PASS  posim (physical_object) is available in this project's .venv")


if __name__ == "__main__":
    main()
