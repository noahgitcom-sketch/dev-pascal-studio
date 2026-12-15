# DEV PASCAL Studio — Development Checklist

This is the source of truth for delivery progress. Status changes only when the corresponding repository work exists. "Implemented" is not the same as "verified": build and device tests are tracked separately.

**Status key:** [x] implemented and committed · [~] initial implementation/scaffolded; verification or completion remains · [ ] not implemented

## Project preparation
- [x] Create GitHub repository under NoahGIT.
- [x] Establish product identity: DEV PASCAL Studio.
- [x] Select native desktop architecture.
- [x] Select Free Pascal + Lazarus LCL foundation.
- [x] Add repository overview, architecture overview, and roadmap.
- [x] Add contribution and security policies.
- [x] Establish this development tracker.
- [x] Record V2 expansion strategy in docs/roadmap/V2_FEATURES.md.
- [ ] Complete dependency/license audit and choose project license.

## V1 Phase 1 — Native IDE foundation
- [~] Native Lazarus LCL application shell (source committed; clean build/runtime verification pending).
- [~] Main IDE window with menu, workspace explorer, editor, output, and status areas.
- [~] SynEdit-based Pascal source editor, syntax highlighting, and line-number gutter (source committed; clean build/runtime verification pending).
- [~] Open, save, save-as, and common unsaved-change prompts.
- [~] Workspace folder selection and root-level file listing (recursive folder tree not implemented).
- [~] Configurable FPC executable path (compiler discovery and startup validation still pending).
- [~] Compile current source and capture compiler output (build execution is currently synchronous).
- [~] Run the last successfully built program.
- [x] Add Debian/Crostini developer dependency installation helper.
- [x] Add Makefile build, run, cleanup, and package targets.
- [~] Add Debian .deb packaging script, desktop launcher, and icon (package build/install verification pending).
- [~] Add Linux native build and package GitHub Actions workflow (workflow result pending).
- [x] Add automated sample Pascal compile/run and shell syntax checks to CI.
- [ ] Asynchronous process controller, cancellation, and non-blocking build/run.
- [ ] Build configurations (Debug/Release).
- [ ] Persist recent projects and user preferences.
- [ ] First clean Linux x86_64 build verified in CI.
- [ ] First Chromebook Crostini build and runtime smoke test verified.

## V1 Phase 2 — Editor intelligence
- [~] SynEdit integration and Lazarus package dependency committed (clean build verification pending).
- [~] Free Pascal syntax highlighter wired into editor (runtime verification pending).
- [~] Line-number gutter enabled (runtime verification pending).
- [ ] Code folding and current-line highlighting.
- [ ] Code completion and parameter hints.
- [ ] Go to declaration/definition and symbol outline.
- [ ] Diagnostics, quick fixes, and formatting.
- [ ] Multi-tab and split editor support.

## V1 Phase 3 — Projects and debugging
- [ ] Native .dpsproj project format and migration versioning.
- [ ] Project templates and unit management.
- [ ] Build profiles and target selection.
- [ ] GDB debugger integration.
- [ ] Breakpoints, stepping, watches, locals, and call stack.
- [ ] Unit test runner and test explorer.

## V1 Phase 4 — Visual development
- [ ] Visual form designer.
- [ ] Component palette and object inspector.
- [ ] Event editor and form preview.
- [ ] Cross-platform GUI component strategy documented and tested.

## V1 Phase 5 — Professional tooling
- [ ] Database browser and SQL editor.
- [ ] Git integration and diff viewer.
- [ ] Plugin API, extension manager, and permissions.
- [ ] Cross-compilation and SDK manager.
- [ ] Documentation/help centre and offline examples.
- [ ] Optional AI assistance integration.

## V1 Phase 6 — Chromebook and Linux distribution
- [ ] ChromeOS/Crostini detection and compatibility checks.
- [ ] Low-memory mode and accessibility settings.
- [~] Debian AMD64 package definition (build and install verification pending).
- [ ] Debian ARM64 package verified.
- [ ] Flatpak package.
- [ ] AppImage package.
- [ ] RPM and portable TAR.GZ packages.
- [ ] Automated GitHub Releases, checksums, and changelog.
- [ ] Update checker and stable/preview channels.

## V1 quality gates
- [ ] Clean build from a fresh checkout.
- [ ] Automated GitHub Actions checks pass.
- [ ] Native IDE opens without runtime errors.
- [ ] Manual compile/run test with sample Pascal program.
- [ ] Error case tested with intentionally invalid Pascal source.
- [ ] Chromebook Crostini smoke test.
- [ ] Debian installer successfully installs, launches, and removes.
- [ ] Release artifacts installed and launched on supported targets.

## V2 — Advanced IDE ecosystem
The complete scope and milestones are in [V2_FEATURES.md](docs/roadmap/V2_FEATURES.md).
- [ ] V2.0 Intelligent Pascal Engine.
- [ ] V2.1 Visual Application Studio.
- [ ] V2.2 Application Publishing Studio.
- [ ] V2.3 Compiler Laboratory.
- [ ] V2.4 Debugging and Performance Laboratory.
- [ ] V2.5 Package Center.
- [ ] V2.6 AI and Collaboration.
- [ ] V2.7 Chromebook and Platform Expansion.
- [ ] V2.8 Integration and Stabilization.

## Current milestone
**Milestone 0.1 — Native shell, first compiler workflow, and install packaging foundation.**

The application source, build scripts, Debian package recipe, and GitHub Actions workflows are committed. Native compilation, package creation, installation, and Chromebook runtime are not yet verified. Continue updating the relevant statuses only after those tests pass.
