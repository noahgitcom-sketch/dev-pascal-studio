# DEV PASCAL Studio

**Write. Compile. Debug. Create.**

DEV PASCAL Studio is a native Pascal development environment for Linux desktops and ChromeOS Linux (Crostini). It is built with Free Pascal and Lazarus LCL, with a dedicated IDE experience rather than a repackaged browser editor.

## First milestone: native IDE foundation

The initial application provides:
- A native Lazarus LCL desktop window.
- Source editor with line numbers and basic Pascal-aware editing.
- File open, save, and save-as operations.
- A project/file explorer for the current workspace.
- Compiler detection and configurable FPC executable path.
- Compile and run actions with captured compiler output.
- A sample Pascal program.
- A development checklist that distinguishes implemented, scaffolded, and planned work.

## Technology

- Free Pascal Compiler (FPC)
- Lazarus LCL
- SynEdit where available in the installed Lazarus package set; a standard memo editor fallback keeps the first build independent of optional packages.
- GDB integration planned for the debugger milestone.
- SQLite planned for local metadata and history.

## Build prerequisites

On Debian/Ubuntu and ChromeOS Linux (Crostini):

```bash
sudo apt update
sudo apt install fpc lazarus lcl-utils
```

Open `app/devpascalstudio.lpi` in Lazarus and build/run it. Alternatively, if Lazarus command-line tools are installed:

```bash
lazbuild app/devpascalstudio.lpi
```

The compiler integration expects `fpc` on PATH by default. Use **Tools → Compiler Settings** to set a custom executable.

## Repository map

- `app/` — native Lazarus application
- `examples/` — sample Pascal programs
- `docs/` — architecture and development documentation
- `packaging/` — Linux packaging definitions
- `tests/` — automated and manual test plans
- `scripts/` — developer utilities
- `DEVELOPMENT_CHECKLIST.md` — project-wide implementation tracker

## Status and scope

This is the first working foundation, not the complete IDE. Visual form design, advanced language intelligence, debugger controls, database tooling, plugins, and distribution packages remain future milestones. See [DEVELOPMENT_CHECKLIST.md](DEVELOPMENT_CHECKLIST.md) and [ROADMAP.md](ROADMAP.md).

## License

The repository license will be selected after reviewing the licensing requirements of the compiler, GUI framework, editor components, and bundled dependencies.
