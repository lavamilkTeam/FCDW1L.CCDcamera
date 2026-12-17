"""Check literal C and Verilog includes against module boundaries."""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
INCLUDE = re.compile(r'^\s*(?:#\s*include|`include)\s*["<]([^">]+)[">]')

# Each module can include its own files and the listed public headers.
# The simulator compiles RTL separately and drives it through module ports.
RULES = {
    "stm32/include": (),
    "stm32/src": ("stm32/include",),
    "stm32/tests": ("stm32/include",),
    "stm32/board": ("stm32/include",),
    "verilog/rtl": (),
    "verilog/sim": (),
    "zynq": (),
}


def check_includes():
    for directory, public in RULES.items():
        base = ROOT / directory
        allowed = [base, *(ROOT / path for path in public)]
        for path in base.rglob("*"):
            if path.suffix.lower() not in {".c", ".h", ".v", ".vh", ".sv", ".svh"}:
                continue
            lines = path.read_text(encoding="utf-8").splitlines()
            for number, line in enumerate(lines, 1):
                match = INCLUDE.match(line)
                if not match:
                    continue
                name = Path(match[1])
                search = [path.parent, *allowed, ROOT]
                targets = ((folder / name).resolve() for folder in search)
                target = next((p for p in targets if p.is_file()), None)
                if name.is_absolute() or (
                    target and not any(target.is_relative_to(root) for root in allowed)
                ):
                    yield f"{path.relative_to(ROOT)}:{number}: forbidden include {name}"


if __name__ == "__main__":
    errors = list(check_includes())
    if errors:
        sys.exit("\n".join(errors))
    print("PASS: include boundaries")
