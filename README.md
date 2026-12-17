# python-template

A [Copier](https://copier.readthedocs.io) template for an eddieland Python package: uv, hatchling with the version
from git tags, ruff with every rule, pyrefly strict, pytest strict, brash's codemods, rumdl for Markdown, actionlint
and zizmor for the workflows, prek git hooks, a CHANGELOG with dated releases, the shared Tag workflow, and optionally
Read the Docs and PyPI publishing.

A project made from it keeps getting the template's changes: `copier update` merges them in, three ways, keeping the
project's own edits.

## Start a project

```sh
uvx copier copy --trust gh:eddieland/python-template my-tool
cd my-tool && git init && make all
```

Copier asks for the distribution name, a one-line description, the oldest Python, and whether the package publishes to
PyPI and has docs on Read the Docs. `--trust` lets it run `uv lock` once, after the first render. Then replace `greet`
with real code, and rewrite the README beyond its first lines.

Repository settings, so it matches the other eddieland repositories. Most come from
[github-config](https://github.com/eddie-on-gh/github-config) once the repository is added there:

- **Rulesets**: on the default branch, a pull request and the `ci-passed` status check. On tags `v*`, creations,
  updates and deletions restricted to admins and the eddieland-release-tagger App.
- **Environments**: `release`, with a required reviewer and `main` only, holding the App's client ID as the variable
  `RELEASE_APP_CLIENT_ID` and its key as the secret `RELEASE_APP_PRIVATE_KEY`. With PyPI, `pypi` too, with a required
  reviewer.
- **PyPI**: a trusted publisher for this repository, workflow `publish.yml`, environment `pypi`.
- **Read the Docs**: import the repository, make `stable` the default version, and add the automation rule that
  activates each tag like `v1.2.3`.

## Update a project

```sh
uvx copier update --trust
```

Run it in the project, on a branch with a clean worktree. It takes the newest `v*` tag of the template, asks the
questions again with the last answers as defaults (`--defaults` keeps them all), and writes Git conflict markers where
the template and the project changed the same lines. `.copier-answers.yml` records the template version the project
is on; edit it only through `copier update`.

## Adopt it in an existing project

```sh
uvx copier copy --trust --overwrite gh:eddieland/python-template .
```

On a branch, in the project. It writes every template file over the project's, so review the diff, keep what is the
project's own, and commit `.copier-answers.yml` with the rest. What is usually the project's own: the README, the
package and its tests (delete the template's `greet` and its test), `docs/api.rst`, the runtime dependencies,
classifiers and per-file ignores in `pyproject.toml`, and its own rules in AGENTS.md, which go into the template's
sections. From then on, `copier update` works.

## Change the template

The project's files are under `template/`; a file ending in `.jinja` is rendered, with `[[ ]]` and `[% %]` as the
delimiters so a workflow's `${{ }}` passes through. `copier.yml` holds the questions. `make check` renders two
variants from the working tree, every default and the other end (Python 3.10, no PyPI, no docs), and runs each one's
own checks; CI does the same. A release is a `v*` tag, which `copier update` in each project then picks up.
