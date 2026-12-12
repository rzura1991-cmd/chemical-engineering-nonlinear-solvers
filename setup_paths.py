from pathlib import Path
import sys

root = Path(__file__).resolve().parent / "Python"
for folder in [root, *root.rglob("*")]:
    if folder.is_dir() and "__pycache__" not in folder.parts:
        sys.path.insert(0, str(folder))