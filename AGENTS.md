# AGENTS.md

Instructions for any agent working in this repository. Humans should read it too.

This repository is a Copier template. Read `README.md` first: how a project is made from it and updated. The rules
for the code a project holds are in `template/AGENTS.md.jinja`, which every project gets; this file is about working
on the template itself.

## How to work

- Small PRs. One concern per PR. Conventional commit messages.
- A change here reaches every project at its next `copier update`. Say in the PR what a project gets, and whether
  it must do anything by hand (a new setting, a new secret).
- Keep `template/` a project you would make by hand: every file there is one a project keeps, and the questions in
  `copier.yml` are few. A difference between projects that is not one of the questions is the project's own edit.
- Delimiters are `[[ ]]`, `[% %]` and `[# #]`, so `${{ }}` in a workflow needs no escaping. Nothing rendered may hold
  those pairs for another reason.
- Dependabot does not read `template/`, so an action pinned there is raised by hand, to the pin a project's
  Dependabot moved to.
- `make check` before pushing: it renders each variant from the working tree into `build/` and runs the project's own
  `make check`, and `make docs` where it has docs. `make lint` checks this repository's own files.

## Formatting

Maximum line length is 120 characters, for every file type, in the template and here.
