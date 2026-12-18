.PHONY: default fix_links lint_markdown server build preview_search clean pyk

CONTENT_PATH := content
PAGEFIND := ./node_modules/.bin/pagefind

default: fix_links lint_markdown

fix_links:
	markdown-tools links_as_references $(CONTENT_PATH)

lint_markdown:
	markdownlint-cli2 --fix "$(CONTENT_PATH)/**/*.md"

server:
	hugo server --disableFastRender

build:
	hugo
	$(PAGEFIND) --site public

# Open http://localhost:1414/search/. Restart after changing content to rebuild the index.
preview_search:
	npm ci
	hugo --baseURL http://localhost:1414/
	$(PAGEFIND) --site public --serve

clean:
	rm -rf $(TMPDIR)/hugo_cache/*

pyk:
	hugo new content --kind notes "pyk/$$(date +%Y-%m-%d-%H%M%S).md"

new_bullet:
	@NUM=$$(ls content/bullets/ | sort -n | tail -1); \
	if [ -n "$$NUM" ]; then \
		NEW_NUM=$$((10#$$NUM + 1)); \
		NEW_NUM=$$(printf "%03d" $$NEW_NUM); \
		hugo new bullets/$$NEW_NUM; \
	else \
		echo "Error: Unexpected result."; \
	fi