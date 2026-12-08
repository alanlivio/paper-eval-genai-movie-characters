MAKEFLAGS += -s --no-print-directory
.DEFAULT_GOAL := help
export PATH := $(HOME)/.local/bin:$(PATH)

.PHONY: help deps test site latex slides serve clean format

help:
	@printf "%s\n" \
		"Usage: make [target]" \
		"" \
		"Targets:" \
		"  help     Display usage and descriptions for available targets" \
		"  deps     Install project and website dependencies" \
		"  test     Run repository and link integrity tests (pytest)" \
		"  site     Build the project website (compiles LaTeX PDFs and slides first)" \
		"  latex    Compile LaTeX documents and copy PDFs into docs/assets/pdfs/" \
		"  slides   Build presentation slides and copy HTML to docs/slides/" \
		"  serve    Build and serve website locally using Zensical" \
		"  clean    Remove build artifacts" \
		"  format   Format LaTeX sources using latexindent and Python code using black"

deps:
	python3 -m pip install zensical pytest --break-system-packages 2>/dev/null || pip install zensical pytest
	which latexmk >/dev/null 2>&1 || (echo "latexmk not found" && exit 1)
	npx --yes @marp-team/marp-cli --version >/dev/null 2>&1 || (echo "marp-cli not found" && exit 1)
	which zensical >/dev/null 2>&1 || (echo "zensical not found" && exit 1)

test:
	python3 -m pytest

latex:
	latexmk -pdf -synctex=1 -interaction=nonstopmode -cd paper/main.tex
	mkdir -p docs/assets/pdfs
	cp paper/main.pdf docs/assets/pdfs/main.pdf

slides:
	mkdir -p docs/slides/assets
	cp -r slides/assets/* docs/slides/assets/ 2>/dev/null || true
	npx --yes @marp-team/marp-cli slides/slides.md -o docs/slides/index.html

site: latex slides
	zensical build

serve: latex slides
	zensical serve

format:
	latexindent -w -s -m -c=/tmp/ -y="defaultIndent: '  '" paper/main.tex 2>/dev/null || true
	python3 -m black -q . 2>/dev/null || true

clean:
	latexmk -C -cd paper/main.tex 2>/dev/null || true
	rm -f paper/*.spl paper/*.synctex.gz paper/paper.tar.gz paper/*.docx
	rm -rf docs/slides docs/assets/pdfs docs/main.pdf site .cache .pytest_cache
