"""How many everyday requests are done directly, without the AI? Prints what it makes of each one, then the count.

    python3 tests/coverage.py            the list in requests.txt
    python3 tests/coverage.py --missed   only those the AI or the panel has to handle
"""
import sys
from importlib.machinery import SourceFileLoader
from importlib.util import module_from_spec, spec_from_loader
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
loader = SourceFileLoader("brain", str(HERE.parent / "bin/s10-hand-brain"))
brain = module_from_spec(spec_from_loader(loader.name, loader))
loader.exec_module(brain)

requests, direct = (HERE / "requests.txt").read_text().split("\n")[:-1], 0
for said in requests:
    steps = brain.reflexes(said)
    direct += bool(steps)
    if not steps or "--missed" not in sys.argv:
        print(f"{said:62} {steps or '-'}")
print(f"\n{direct} of {len(requests)} are done directly")
