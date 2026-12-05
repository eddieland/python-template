# python-template

A Python package on eddieland's toolchain: uv, hatchling with the version from git tags, ruff with every rule, pyrefly
strict, pytest strict, rumdl for Markdown, actionlint and zizmor for the workflows, and prek git hooks. Pushing a `v*`
tag publishes to PyPI by trusted publishing, behind a reviewer.

## Start a project from it

1. On GitHub, **Use this template** → **Create a new repository**, then clone it.
2. `make rename NAME=my-tool`, then `uv lock && make all`. Edit the description and keywords in `pyproject.toml`,
   replace `greet` with real code, and rewrite this README.
3. Repository settings, so it matches the other eddieland repos:
   - **Rulesets**: on the default branch, require a pull request with 1 approval and the `ci-passed` status check,
     with Repository admin allowed to bypass. On tags `v*`, restrict creations, updates and deletions to Repository
     admin.
   - **Actions → General → Workflow permissions**: read repository contents and packages.
   - **Environments**: create `pypi`, with yourself as a required reviewer.
   - **PyPI**: add a trusted publisher for this repository, workflow `publish.yml`, environment `pypi`.
4. If an agent should work on it, add the repository to `REPOS` in agentbox and give the bot Write.

## Develop

Needs [uv](https://docs.astral.sh/uv/).

```sh
uv sync      # the environment, with every dev tool
make hooks   # optional: the formatters and linters on each commit
make all     # format, lint, type check, and test
```

`make` alone lists every target. [AGENTS.md](AGENTS.md) holds the rules for humans and agents alike.

## Release

```sh
git tag v0.1.0 && git push origin v0.1.0
```

The tag is the version: `Publish` builds it, checks the version built is the tag's, and waits for the `pypi`
environment's reviewer before uploading.
