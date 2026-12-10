MAKEFLAGS += -s --no-print-directory
.DEFAULT_GOAL := help
export PATH := $(HOME)/.local/bin:$(PATH)

.PHONY: help deps test site latex serve clean format submission

help:
	@printf "%s\n" \
		"Usage: make [target]" \
		"" \
		"Targets:" \
		"  help        Display usage and descriptions for available targets" \
		"  deps        Install project and website dependencies" \
		"  test        Run repository and link integrity tests (pytest)" \
		"  site        Build the project website (compiles LaTeX PDF first)" \
		"  latex       Compile named (main.pdf) and anonymised (main_anonymized.pdf) PDFs" \
		"  submission  Build both PDFs and package submission archive (paper/submission.zip)" \
		"  serve       Build and serve website locally using Zensical" \
		"  clean       Remove build artifacts" \
		"  format      Format LaTeX sources using latexindent and Python code using black"

deps:
	python3 -m pip install zensical pytest --break-system-packages 2>/dev/null || pip install zensical pytest
	which latexmk >/dev/null 2>&1 || (echo "latexmk not found" && exit 1)
	which zensical >/dev/null 2>&1 || (echo "zensical not found" && exit 1)

test:
	python3 -m pytest

latex:
	latexmk -pdf -synctex=1 -interaction=nonstopmode -cd paper/main.tex
	latexmk -pdf -synctex=1 -interaction=nonstopmode -jobname=main_anonymized -usepretex="\def\ANONYMISED{}" -cd paper/main.tex
	mkdir -p docs/assets/pdfs
	cp paper/main_anonymized.pdf docs/assets/pdfs/main.pdf

submission: latex
	rm -f paper/submission.zip
	cd paper && python3 -m zipfile -c submission.zip main.pdf main_anonymized.pdf main.tex references.bib main.bbl interact.cls tfcad.bst assets/

site: latex
	zensical build

serve: latex
	zensical serve

format:
	latexindent -w -s -m -c=/tmp/ -y="defaultIndent: '  '" paper/main.tex 2>/dev/null || true
	python3 -m black -q . 2>/dev/null || true

clean:
	latexmk -C -cd paper/main.tex 2>/dev/null || true
	latexmk -C -jobname=main_anonymized -cd paper/main.tex 2>/dev/null || true
	rm -f paper/*.spl paper/*.synctex.gz paper/paper.tar.gz paper/submission.zip paper/*.docx paper/main_anonymized.*
	rm -rf docs/assets/pdfs docs/main.pdf site .cache .pytest_cache
