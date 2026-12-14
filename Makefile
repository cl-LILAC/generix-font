PREFIX   ?= $(HOME)/.local
FONT_DIR ?= $(PREFIX)/share/fonts/generix-font

.PHONY: all build install uninstall specimen clean

all: build

build:
	./scripts/build.sh

install:
	@if [ -z "$$(ls -A dist/TTF/*.ttf 2>/dev/null)" ]; then \
	  echo "ERROR: dist/TTF/*.ttf not found. Run 'make build' first." >&2; exit 1; \
	fi
	install -d "$(FONT_DIR)"
	install -m 0644 dist/TTF/*.ttf "$(FONT_DIR)/"
	@if command -v fc-cache >/dev/null 2>&1; then \
	  fc-cache -f "$(FONT_DIR)"; \
	fi
	@echo "Installed Generix CADR fonts into $(FONT_DIR)"

uninstall:
	rm -rf "$(FONT_DIR)"
	@if command -v fc-cache >/dev/null 2>&1; then \
	  fc-cache -f; \
	fi

specimen:
	./scripts/render-specimen.sh assets/specimen.png

clean:
	rm -rf dist/TTF/*.ttf dist/WOFF2/*.woff2
