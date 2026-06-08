# glossdoc Makefile — install the plugin + CLI, check the gloss catalog.
# glossdoc renders one source through many glosses. The CLI is bin/glossdoc;
# the engine is skills/glossdoc/; the catalog is glosses/.

ROOT := $(abspath $(dir $(firstword $(MAKEFILE_LIST))))
PORT ?= 8734
DIR  ?= examples/findings-rate-limit
LINT_DOC_PATHS := README.md skills glosses

.PHONY: help install uninstall doctor glosses serve test lint-docs

help: ## Show available targets
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[35m%-14s\033[0m %s\n", $$1, $$2}'

install: ## Register the glossdoc plugin + put the CLI on PATH
	@bash $(ROOT)/scripts/install.sh

uninstall: ## Remove the glossdoc CLI symlink from PATH
	@for d in "$$HOME/.local/bin" /opt/homebrew/bin /usr/local/bin "$$HOME/bin"; do \
		if [ -L "$$d/glossdoc" ] && [ "$$(readlink "$$d/glossdoc")" = "$(ROOT)/bin/glossdoc" ]; then \
			rm -f "$$d/glossdoc"; echo "removed $$d/glossdoc"; fi; \
	done

doctor: ## Sanity check the install
	@bash $(ROOT)/scripts/doctor.sh

glosses: ## List the gloss catalog
	@$(ROOT)/bin/glossdoc glosses

serve: ## Serve a composite over HTTP (DIR=path PORT=8734)
	@$(ROOT)/bin/glossdoc serve $(DIR) $(PORT)

test: ## Run the CLI smoke tests
	@bash $(ROOT)/tests/run.sh

lint-docs: ## Flag leftover TODO/FIXME in docs
	@bad=0; \
	echo "==> TODO/FIXME/XXX leftovers"; \
	if grep -rnE '\b(TODO|FIXME|XXX)\b' $(LINT_DOC_PATHS) 2>/dev/null; then bad=1; fi; \
	if [ $$bad -eq 0 ]; then echo "docs lint: clean"; else echo "docs lint: FAILED"; exit 1; fi
