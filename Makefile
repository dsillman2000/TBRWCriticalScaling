.DEFAULT_GOAL := all
.PHONY: all build smoke clean check

all: build

help:
	@echo "Targets:"
	@echo "  build   build the TBRWCriticalScaling library (lake build)"
	@echo "  smoke   run the computable smoke executable"
	@echo "  check   build and run smoke"
	@echo "  clean   lake clean"

build:
	lake build

smoke:
	lake exe smoke_TBRWCriticalScaling

check: build smoke

clean:
	lake clean
