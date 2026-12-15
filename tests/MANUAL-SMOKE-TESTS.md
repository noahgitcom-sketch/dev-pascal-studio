# Initial Native IDE Smoke Tests

Run these checks after building on a supported Debian/Linux desktop or Chromebook Crostini environment.

## Environment
- [ ] Install `fpc`, `lazarus`, and `lcl-utils`.
- [ ] Confirm `fpc -iV` prints a compiler version.
- [ ] Confirm `lazbuild --version` runs.
- [ ] Build with `make build`.

## Application
- [ ] Launch with `make run` or `./app/devpascalstudio`.
- [ ] Confirm the main window opens without a missing-resource error.
- [ ] Confirm the editor, project explorer, output panel, menu and status bar are visible.
- [ ] Create a new file, type Pascal code, save it, close/reopen it.
- [ ] Open the example at `examples/hello-pascal/hello.pas`.

## Compiler workflow
- [ ] Confirm the configured compiler executable is found.
- [ ] Compile a saved Pascal source file.
- [ ] Confirm compiler messages appear in the output panel.
- [ ] Confirm a successful build creates the executable output.
- [ ] Run the executable and confirm its output is captured.
- [ ] Introduce a syntax error and confirm the non-zero build result is shown.

## Workspace
- [ ] Choose a workspace folder.
- [ ] Confirm root-level files appear in the explorer.
- [ ] Double-click a Pascal source file and confirm it opens.

## Known limitations in this milestone
- Build/run currently waits in the UI message loop; cancellation and a dedicated background process controller are not implemented.
- The explorer currently lists files in the workspace root, not a recursive folder tree.
- The editor currently uses the standard LCL memo control; SynEdit, syntax coloring, code completion and line-number gutter are not yet integrated.
- Unsaved-change confirmation is not yet comprehensive across every file/workspace transition.
- Settings are not yet persisted between application sessions.

Record platform, Lazarus version, FPC version, test result and any error output in the issue or pull request.
