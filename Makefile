.DEFAULT_GOAL := help

.PHONY: help check lint render

# Each variant renders the template with one set of answers, and `make check` runs the rendered project's own checks.
# `default` takes every default; `oldest` is the other end: the oldest Python, no PyPI, no docs.
VARIANTS := default oldest
BUILD := build

help: ## Show this help
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_-]+:.*## / {printf "  \033[36m%-6s\033[0m %s\n", $$1, $$2}' \
		$(MAKEFILE_LIST)

render: ## Render every variant into build/ from the working tree, committed or not
	rm -rf $(BUILD)
	@for v in $(VARIANTS); do ./scripts/render.sh $$v $(BUILD)/$$v || exit 1; done

check: render ## Render every variant, then run its checks: make check, and make docs where it has docs
	@for v in $(VARIANTS); do \
		echo "== $$v"; \
		$(MAKE) -C $(BUILD)/$$v check || exit 1; \
		if [ -f $(BUILD)/$$v/docs/conf.py ]; then $(MAKE) -C $(BUILD)/$$v docs || exit 1; fi; \
	done

# The template's own files: its Markdown and its workflow. Each tool runs from uvx, so this repository has no lockfile.
lint: ## Lint this repository's own files: rumdl, actionlint, zizmor
	uvx rumdl check README.md AGENTS.md CLAUDE.md
	uvx --from actionlint-py actionlint
	uvx zizmor --offline --quiet .github
