# Architecture Overview

## Application model
DEV PASCAL Studio is a native Object Pascal desktop application using Lazarus LCL. The application owns its editor and workspace UI; FPC is invoked as an external compiler process.

## Initial modules
- `app/src/app.lpr`: application entry point.
- `app/src/mainform.pas`: first UI shell and initial file/build workflow.
- `app/devpascalstudio.lpi`: Lazarus project configuration.

The first shell intentionally uses standard LCL controls so it can build without optional component packages. SynEdit remains the intended editor upgrade after package availability and license requirements are verified.

## Compiler process
The current build action saves the active file, invokes the configured FPC executable with an explicit output path, captures standard output/error, and reports the exit code. This first implementation pumps the LCL message loop while waiting; a dedicated worker/process controller with cancellation is required before treating the build system as production-ready.

## Planned boundaries
As the project grows, move compiler invocation, project parsing, settings persistence, and debugger protocol handling into independent units. UI forms should orchestrate these services rather than own all business logic.

## Platform strategy
Use LCL abstractions for native desktop UI. Keep process launching, paths, packaging, and platform detection behind platform services as multi-OS support is added.
