.DEFAULT_GOAL := all
.PHONY: all build smoke paper clean-paper clean check

all: build

help:
	@echo "Targets:"
	@echo "  build       build the TBRWCriticalScaling library (lake build)"
	@echo "  smoke       run the computable smoke executable"
	@echo "  paper       build paper/main.pdf with lualatex"
	@echo "  clean-paper remove paper build artifacts"
	@echo "  check       build and run smoke"
	@echo "  clean       lake clean"

build:
	lake build

smoke:
	lake exe smoke_TBRWCriticalScaling

paper:
	cd paper && lualatex -interaction=nonstopmode -halt-on-error main.tex
	cd paper && lualatex -interaction=nonstopmode -halt-on-error main.tex

clean-paper:
	rm -f paper/main.aux paper/main.log paper/main.out

check: build smoke

clean:
	lake clean
