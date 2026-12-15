# DEV PASCAL Studio

**Write. Compile. Debug. Create.**

DEV PASCAL Studio is a native Pascal development environment for Linux desktops and ChromeOS Linux (Crostini). It is built with Free Pascal and Lazarus LCL, with a dedicated IDE experience rather than a repackaged browser editor.

## Current milestone: 0.1 — Native IDE foundation

The first application shell includes:
- Native Lazarus LCL desktop window.
- SynEdit-based Pascal source editor with syntax highlighting and line numbers.
- File open, save, save-as, and unsaved-change prompts for common transitions.
- Workspace folder selection and root-level file explorer.
- Configurable Free Pascal compiler executable.
- Compile current source and display compiler output.
- Run the last successfully compiled program.
- Sample Pascal program and manual smoke-test plan.

**Current limitations:** SynEdit is integrated in source, but a clean Lazarus build is still pending. Code completion, multiple editor tabs, a recursive project tree, persistent settings, background builds, and integrated debugging are not yet implemented. See [DEVELOPMENT_CHECKLIST.md](DEVELOPMENT_CHECKLIST.md).

## Technology

- Free Pascal Compiler (FPC)
- Lazarus LCL
- Standard LCL editor control for the first shell; SynEdit is planned after its package integration is verified.
- GDB integration planned for the debugger milestone.
- SQLite planned for local metadata and history.

## Install build prerequisites

On Debian/Ubuntu and ChromeOS Linux (Crostini), from the repository root:

```bash
make install-deps
```

This installs FPC, Lazarus, Lazarus command-line build tools, and the GTK2 LCL backend.

## Build and run from source

```bash
make build
make run
```

The equivalent direct build command is:

```bash
lazbuild --ws=gtk2 app/devpascalstudio.lpi
```

The IDE expects `fpc` on PATH by default. Use **Tools → Compiler Settings** to set a custom compiler executable.

## Create a Debian installer

After installing the development prerequisites:

```bash
make package-deb
```

The package is written to `dist/`. Install the generated package with:

```bash
sudo apt install ./dist/dev-pascal-studio_0.1.0_$(dpkg --print-architecture).deb
```

The filename varies with the current application version and CPU architecture. The package currently targets GTK2-based Linux desktops and is not yet a certified release.

## Repository map

- `app/` — native Lazarus application
- `examples/` — sample Pascal programs
- `docs/` — architecture and development documentation
- `packaging/` — Linux packaging definitions
- `tests/` — automated and manual test plans
- `scripts/` — developer and packaging utilities
- `DEVELOPMENT_CHECKLIST.md` — project-wide implementation tracker
- `docs/roadmap/V2_FEATURES.md` — planned V2 product expansion

## Product roadmap

V1 focuses on a reliable, native Pascal IDE and installable Linux package. V2 expands language intelligence, visual application design, publishing, performance tools, package management, collaboration, and optional AI. See [ROADMAP.md](ROADMAP.md) and [V2 feature plan](docs/roadmap/V2_FEATURES.md).

## License

The repository license will be selected after reviewing the licensing requirements of the compiler, GUI framework, editor components, and bundled dependencies.
