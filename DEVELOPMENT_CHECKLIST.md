# DEV PASCAL Studio — Development Checklist

This is the source of truth for implementation progress. Status is updated only when work is present in the repository and has been reviewed.

**Status key:** [x] implemented and committed · [~] partially implemented/scaffolded · [ ] planned/not implemented

## Project preparation
- [x] Create GitHub repository under NoahGIT.
- [x] Establish product identity: DEV PASCAL Studio.
- [x] Select native desktop architecture.
- [x] Select Free Pascal + Lazarus LCL foundation.
- [x] Add repository overview and build prerequisites.
- [x] Establish this development tracker.
- [~] Add initial application directory and source files (first native shell milestone; build validation pending).
- [ ] Complete dependency/license audit and choose project license.
- [ ] Add contribution and security policies.

## Phase 1 — Native IDE foundation
- [~] Native Lazarus LCL application shell.
- [~] Main IDE window with menu, workspace explorer, editor, output and status areas.
- [~] Basic Pascal source editing and line numbers.
- [~] Open, save and save-as source files.
- [~] Workspace folder selection and file listing.
- [~] FPC executable setting and compiler detection.
- [~] Compile current source and display compiler output.
- [~] Run last successfully built program.
- [ ] Asynchronous build process with cancellation and non-blocking UI.
- [ ] Build configurations (Debug/Release).
- [ ] Persist recent projects and user preferences.
- [ ] First clean Linux x86_64 build verified in CI and on a Chromebook.

## Phase 2 — Editor intelligence
- [ ] SynEdit integration verified against supported Lazarus packages.
- [ ] Pascal syntax highlighting and code folding.
- [ ] Code completion and parameter hints.
- [ ] Go to declaration/definition and symbol outline.
- [ ] Diagnostics, quick fixes and formatting.
- [ ] Multi-tab and split editor support.

## Phase 3 — Projects and debugging
- [ ] Native .dpsproj project format and migration versioning.
- [ ] Project templates and unit management.
- [ ] Build profiles and target selection.
- [ ] GDB debugger integration.
- [ ] Breakpoints, stepping, watches, locals and call stack.
- [ ] Unit test runner and test explorer.

## Phase 4 — Visual development
- [ ] Visual form designer.
- [ ] Component palette and object inspector.
- [ ] Event editor and form preview.
- [ ] Cross-platform GUI component strategy documented and tested.

## Phase 5 — Advanced tools
- [ ] Database browser and SQL editor.
- [ ] Git integration and diff viewer.
- [ ] Plugin API, extension manager and permissions.
- [ ] Cross-compilation and SDK manager.
- [ ] Documentation/help centre and offline examples.
- [ ] Optional AI assistance integration.

## Phase 6 — Chromebook and Linux distribution
- [ ] ChromeOS/Crostini detection and compatibility checks.
- [ ] Low-memory mode and accessibility settings.
- [ ] Debian AMD64 package.
- [ ] Debian ARM64 package.
- [ ] Flatpak package.
- [ ] AppImage package.
- [ ] RPM and portable TAR.GZ packages.
- [ ] Automated GitHub Releases, checksums and changelog.
- [ ] Update checker and stable/preview channels.

## Quality gates
- [ ] Clean build from a fresh checkout.
- [ ] Automated tests pass.
- [ ] No compiler warnings introduced without explanation.
- [ ] Manual compile/run test with sample Pascal program.
- [ ] Chromebook Crostini smoke test.
- [ ] Release artifacts installed and launched on supported targets.

## Current milestone
**Milestone 0.1 — Native shell and first compile/run workflow.**

The initial source establishes the main application and basic compiler workflow. Items marked [~] are not considered complete until a clean Lazarus build and runtime smoke test have been recorded.
