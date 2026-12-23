# AGENTS.md

Instructions for any agent working in this repository. Humans should read it too.

This repository is a Copier template. Read `README.md` first: how a project is made from it and updated. The rules
for the code a project holds are in `template/AGENTS.md.jinja`, which every project gets; this file is about working
on the template itself.

## Commands

```sh
make check                  # render every variant, then run each one's own checks
make render                 # only render them, into build/default and build/oldest
make -C build/default test  # one check of a variant already rendered
make lint                   # this repository's own Markdown and workflow
```

Both `make check` and `make render` read the working tree, committed or not. `make check` also builds the docs of the
variant that has them, which needs access to `docs.python.org`.

## How to work

- Work on a branch and open a pull request; never push to `main`. One concern per pull request, kept small.
- Pull requests are squash-merged, so the title (or a single commit's subject) becomes the commit on `main`: give both
  the same words, ones a person can read, with a conventional commit prefix.
- Run `make lint` and `make check` before every push. Say in the pull request what changed, how you checked it and what
  you could not check.
- Open it as a draft. A fresh reviewer (an agent that did not write it) reads the diff, and its findings are settled,
  before it merges. Leave merging to Eddie unless he says otherwise.
- Record in the repository what a future session needs (a decision, a trap, a measurement): nothing else is kept.
- A change here reaches every project at its next `copier update`, which takes the template's newest `v*` tag. Say in
  the pull request what a project gets, and whether it must do anything by hand (a new setting, a new secret).

## Traps

- Keep `template/` a project you would make by hand: every file there is one a project keeps, and the questions in
  `copier.yml` are few. A difference between projects that is not one of the questions is the project's own edit.
- Delimiters are `[[ ]]`, `[% %]` and `[# #]`, so `${{ }}` in a workflow needs no escaping. Nothing rendered may hold
  those pairs for another reason.
- Dependabot does not read `template/`, so an action pinned there is raised by hand, to the pin a project's
  Dependabot moved to.
- A new variant needs its answers in `scripts/render.sh` and its name in `VARIANTS` in the `Makefile`.
- Maximum line length is 120 characters, for every file type, in the template and here.
