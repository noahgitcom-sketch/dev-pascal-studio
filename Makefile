LAZBUILD ?= lazbuild
PROJECT := app/devpascalstudio.lpi
BINARY := app/devpascalstudio

.PHONY: help install-deps check-deps build run package-deb clean

help:
	@echo "DEV PASCAL Studio developer targets:"
	@echo "  make install-deps  Install Debian/Crostini build prerequisites"
	@echo "  make check-deps    Check for Lazarus and Free Pascal tools"
	@echo "  make build         Build the native Lazarus application"
	@echo "  make run           Build and launch the application"
	@echo "  make package-deb   Build the app and create a local Debian package"
	@echo "  make clean         Remove generated build output"

install-deps:
	bash scripts/install-dev-deps-debian.sh

check-deps:
	@command -v fpc >/dev/null 2>&1 || (echo "Missing Free Pascal: run 'make install-deps'" && exit 1)
	@command -v $(LAZBUILD) >/dev/null 2>&1 || (echo "Missing lazbuild: run 'make install-deps'" && exit 1)
	@fpc -iV
	@$(LAZBUILD) --version

build: check-deps
	$(LAZBUILD) --ws=gtk2 $(PROJECT)
	@test -x $(BINARY) || (echo "Build did not create $(BINARY)" && exit 1)

run: build
	./$(BINARY)

package-deb: build
	bash scripts/package-deb.sh

clean:
	rm -rf app/lib app/backup build dist
	rm -f $(BINARY) app/*.compiled app/*.or app/*.res
