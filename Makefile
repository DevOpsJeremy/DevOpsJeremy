.PHONY: install-markdown-lint-formatter install-markdown-lint pre-docs-lint docs-lint install-cspell -pre-spell-check spell-check lint

define HEADER
	@printf "\n-----\n%s\n-----\n\n" "$@"
endef

NPM_MARKDOWN_LINT_FORMATTER_VERSION ?= 0.0.10
install-markdown-lint-formatter:
	$(HEADER)
	npm install -g markdownlint-cli2-formatter-pretty@$(NPM_MARKDOWN_LINT_FORMATTER_VERSION)

NPM_MARKDOWN_LINT_VERSION ?= 0.24.2
install-markdown-lint:
	$(HEADER)
	npm install -g markdownlint-cli2@$(NPM_MARKDOWN_LINT_VERSION)

pre-docs-lint: install-markdown-lint install-markdown-lint-formatter

MARKDOWN_LINT_GLOB ?= '**/*.md'
docs-lint: pre-docs-lint
	$(HEADER)
	markdownlint-cli2 $(MARKDOWN_LINT_GLOB)

NPM_CSPELL_VERSION ?= 10.1.0
install-cspell:
	$(HEADER)
	npm install -g cspell@$(NPM_CSPELL_VERSION)

pre-spell-check: install-cspell

spell-check: pre-spell-check
	$(HEADER)
	cspell

lint: docs-lint spell-check
