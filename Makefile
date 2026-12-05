.DEFAULT_GOAL := help

.PHONY: help all check fmt lint test hooks rename

help: ## Show this help
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_-]+:.*## / {printf "  \033[36m%-6s\033[0m %s\n", $$1, $$2}' \
		$(MAKEFILE_LIST)

all: fmt check ## Everything to run before committing: fmt, then check

check: lint test ## Verify without modifying files: lint, then test (what CI runs)

fmt: ## Run the formatters: ruff (imports, trailing commas, format), rumdl
	uv run ruff check --select I,COM812 --fix .
	uv run ruff format .
	uv run rumdl fmt .

# zizmor runs offline, so the lint needs no GitHub token and gives the same answer on every machine.
lint: ## Lint and type check: ruff, pyrefly, rumdl, actionlint, zizmor
	uv run ruff format --check .
	uv run ruff check .
	uv run pyrefly check
	uv run rumdl check .
	uv run actionlint
	uv run zizmor --offline --quiet .

test: ## Run the tests
	uv run pytest -q

hooks: ## Install the git hooks (prek): the formatters and linters on each commit
	uv run prek install

# Once, right after creating a repository from the template: NAME is the distribution name, such as my-tool.
rename: ## Rename the package everywhere: make rename NAME=my-tool
	@test -n "$(NAME)" || { echo "usage: make rename NAME=my-tool"; exit 2; }
	python3 scripts/rename.py "$(NAME)"
