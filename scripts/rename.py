"""Rename the template's package to a new project's name, once, right after creating the repository.

Replaces ``python-template`` and ``python_template`` in every tracked text file, moves ``src/python_template``, then
removes itself and the ``rename`` target from the Makefile. Run ``uv lock`` afterwards.
"""

import re
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Final

#: The distribution name the template ships with.
OLD_DIST: Final = "python-template"
#: The import name the template ships with.
OLD_PKG: Final = "python_template"
#: What a new distribution name must look like: lowercase words joined by hyphens.
NAME_PATTERN: Final = re.compile(r"^[a-z][a-z0-9]*(-[a-z0-9]+)*$")


def main(argv: list[str]) -> int:
    """Rename the package.

    Args:
        argv: The command line, without the program name: the new distribution name.

    Returns:
        The exit code.
    """
    if len(argv) != 1 or not NAME_PATTERN.match(argv[0]):
        print("usage: scripts/rename.py my-tool  (lowercase, words joined by hyphens)", file=sys.stderr)
        return 2
    dist = argv[0]
    pkg = dist.replace("-", "_")
    root = Path(__file__).resolve().parent.parent
    git = shutil.which("git")
    if git is None:
        print("git is not on PATH", file=sys.stderr)
        return 1
    # A fixed argument list, no shell: nothing from the command line reaches git.
    listing = subprocess.run([git, "ls-files"], cwd=root, check=True, capture_output=True, text=True)  # noqa: S603
    files = listing.stdout.split()
    for name in files:
        path = root / name
        if path.name == "uv.lock" or path == Path(__file__).resolve():
            continue
        text = path.read_text(encoding="utf-8")
        new = text.replace(OLD_DIST, dist).replace(OLD_PKG, pkg)
        if new != text:
            path.write_text(new, encoding="utf-8")
    (root / "src" / OLD_PKG).rename(root / "src" / pkg)
    _drop_rename_target(root / "Makefile")
    Path(__file__).unlink()
    print(f"Renamed to {dist} ({pkg}). Now: uv lock && make check, and edit the description in pyproject.toml.")
    return 0


def _drop_rename_target(makefile: Path) -> None:
    text = makefile.read_text(encoding="utf-8")
    text = re.sub(r"\n# Once, right after creating.*?scripts/rename\.py \"\$\(NAME\)\"\n", "\n", text, flags=re.DOTALL)
    text = text.replace(" hooks rename\n", " hooks\n")
    makefile.write_text(text, encoding="utf-8")


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
