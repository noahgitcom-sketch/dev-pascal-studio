LAZBUILD ?= lazbuild
PROJECT := app/devpascalstudio.lpi
BINARY := app/devpascalstudio

.PHONY: help check-deps build run clean

help:
	@echo "DEV PASCAL Studio developer targets:"
	@echo "  make check-deps  Check for Lazarus and Free Pascal tools"
	@echo "  make build       Build the native Lazarus application"
	@echo "  make run         Build and launch the application"
	@echo "  make clean       Remove generated build output"

check-deps:
	@command -v fpc >/dev/null 2>&1 || (echo "Missing Free Pascal: install fpc" && exit 1)
	@command -v $(LAZBUILD) >/dev/null 2>&1 || (echo "Missing lazbuild: install Lazarus" && exit 1)
	@fpc -iV

build: check-deps
	$(LAZBUILD) --ws=gtk2 $(PROJECT)

run: build
	./$(BINARY)

clean:
	rm -rf app/lib app/backup
	rm -f $(BINARY) app/*.compiled app/*.or app/*.res
