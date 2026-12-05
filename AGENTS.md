# AGENTS.md

Instructions for any agent working in this repository. Humans should read it too.

Read `README.md` first: what the package is for and how to work on it.

## How to work

- Small PRs. One concern per PR. Conventional commit messages.
- A change to what other projects rely on (public functions, their arguments and errors, a command's flags and exit
  codes) says so in its PR.
- When unsure, prefer the smaller change and leave a note in the PR. Do not invent requirements.
- Never edit `.github/workflows/` unless the task is about CI, and say so in the PR.

## Toolchain

- Python 3.12+. Package layout `src/python_template/`.
- `uv` for everything: `uv sync`, `uv run`. `hatchling` builds it, and the version comes from the latest `v*` tag.
- No runtime dependencies yet. Add one only when the stdlib makes the code materially worse, and say why in the PR
  and in a comment beside it in `pyproject.toml`. A command line is `click`, never argparse. A dev-only tool gets a
  comment where it is configured saying what it is for.
- `make fmt`, then `make lint` and `make test`, before pushing: all three take seconds. `make check` is lint and test,
  and never rewrites files. CI runs the lint, and the tests under each supported Python.
- ruff selects every stable rule, and preview rules named one by one. Opt out with a commented `ignore` entry or a
  `noqa` with a code; never narrow `select`. `pyrefly` type-checks in strict mode. `pytest` runs in strict mode,
  where a warning fails the test that raised it. `rumdl` lints and formats Markdown; `actionlint` and `zizmor` lint
  the workflows, where every action is pinned to a commit.

## Formatting

Maximum line length is 120 characters, for every file type: Python (ruff), Markdown (rumdl), and the rest
(`.editorconfig`). Do not reflow existing text to fill 120 columns; wrap new or edited prose at 120. The exceptions
are lines that cannot be broken: long URLs, Markdown tables and code blocks.

## Code conventions

- Fully typed, `pyrefly` strict clean, the tests included.
- A public module, class, or function has a Google docstring, with Returns, Yields, and Raises sections that match
  its body. Every docstring opens with a one-line summary ending in a period.
- A parameter takes the most general type its body needs (`Iterable`, `Collection`, `Sequence`, `Mapping`,
  `AbstractSet`); a return keeps the concrete type it builds.
- A module constant is `UPPER_CASE` and `Final`; a type alias is a `type` statement.
- A comment that says what a constant or field is, is a `#:` doc comment directly above it. A note on why the code is
  so stays a plain `#`.
- A frozen dataclass holds no mutable collection type.
- Modules are in newspaper order: the docstring, what Python needs at import time, the public names, most important
  first, then the private helpers, each below the first function that calls it.
- No global mutable state.

## Tests

- pytest, plain functions, `tests/test_<topic>.py`. A test's name says the behaviour it pins.
- Patch with `unittest.mock` as context managers (`with mock.patch.object(..., autospec=True):`), never
  `monkeypatch`, and spec every mock.
- No network in tests.
