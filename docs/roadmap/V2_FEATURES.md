# DEV PASCAL Studio V2 — Expansion Plan

V2 is a major product expansion, not a replacement for a reliable V1. V1 must first deliver a stable native IDE with editing, project handling, compiler integration, debugging foundations, and dependable Linux/ChromeOS packaging.

## V2 product goals

1. Turn the editor into an intelligent Pascal development environment.
2. Make visual desktop application development practical inside the IDE.
3. Make building, packaging, and publishing applications a guided workflow.
4. Give developers tools to inspect and improve runtime performance.
5. Provide an ecosystem for reusable libraries, components, and extensions.
6. Add optional AI and team collaboration without making either mandatory.
7. Improve Chromebook resource efficiency and Linux hardware coverage.

## V2.0 — Intelligent Pascal Engine
- Language server / parser-based code intelligence.
- Context-aware completion, parameter hints, symbol outline, and navigation.
- Find references and safe project-wide rename.
- Refactoring actions such as extract method and organize units.
- Diagnostics, quick fixes, and formatting.
- Inline compiler diagnostics and error explanations.
- Documentation generation and code insight views.

## V2.1 — Visual Application Studio
- Visual form designer and live preview.
- Component palette and component library.
- Object/property inspector and event editor.
- Visual menus, toolbars, resources, and icons.
- Layout containers, alignment, anchors, and tab-order tools.
- Form/code synchronization and custom component authoring.
- Accessibility inspection for designed forms.

## V2.2 — Application Publishing Studio
- Guided export wizard and target profiles.
- Linux native executable and Debian package publishing.
- Portable TAR.GZ, Flatpak, and AppImage workflows.
- Windows cross-build and installer generation where toolchains allow.
- Android APK/AAB export where compiler, SDK, NDK, and signing requirements are met.
- Application metadata, icons, versioning, signing, and release notes.
- Dependency bundling and artifact validation.

## V2.3 — Compiler Laboratory
- Multiple compiler installations and version selection.
- Cross-compilation profiles and target architecture manager.
- Linker and resource compiler settings.
- Build optimization profiles and reproducible build settings.
- Build dependency graph, timing, and artifact comparison.
- SDK and external toolchain manager.

## V2.4 — Debugging and Performance Laboratory
- Integrated GDB debugger with breakpoints, stepping, watches, locals, and call stack.
- CPU and memory profiler integrations.
- Allocation tracking and memory leak analysis.
- Thread inspection and diagnostics.
- Crash reports, core dump inspection, and benchmark reports.

## V2.5 — Package Center
- Package and dependency manager.
- Version constraints and lockfiles.
- Local and remote package sources.
- Library discovery and package publishing.
- Component and extension discovery.
- Extension signing, compatibility checks, permissions, and update controls.
- Dependency vulnerability notifications using available advisory sources.

## V2.6 — AI and Collaboration
- Optional configurable AI providers and local models.
- Project-aware code explanation and generation.
- Multi-file change proposals with review before applying.
- Compiler error and bug investigation assistance.
- Test and documentation generation.
- Optional shared sessions, comments, and code review tools.
- Remote Linux workspaces over SSH and remote debugging.

## V2.7 — Chromebook and Platform Expansion
- Crostini environment detection and diagnostics.
- Low-memory mode and background workload controls.
- ARM64 optimization and testing.
- Touch, trackpad, and Chromebook keyboard improvements.
- External storage and shared-folder support.
- Offline compiler and documentation packs.
- Expand Linux distribution and Windows/macOS compatibility after verification.

## V2.8 — Integration and stabilization
- End-to-end tests across major workflows.
- Performance, accessibility, and security reviews.
- Upgrade and project migration tests.
- Package signing and release provenance.
- Documentation and stable release readiness.

## V2 engineering principles
- V2 features must be optional or modular where practical.
- The IDE must remain useful offline.
- AI services must be opt-in and must not transmit source code without user consent.
- Cross-compilation claims must be backed by documented toolchain prerequisites.
- Native desktop performance and low-resource Chromebook operation remain design requirements.
- Every feature is marked implemented only after code, tests, and documentation are present.

## Sequencing rule

V2 feature development starts after the V1 release gates are met: clean build, working file editing, compile/run, project persistence, reliable process handling, debugger baseline, Chromebook smoke test, and at least one verified installable Linux package.
