# Contributing

Thanks for helping with DEV PASCAL Studio.

## Before changing code
1. Read README.md, ROADMAP.md, and DEVELOPMENT_CHECKLIST.md.
2. Keep changes focused and explain architectural decisions.
3. Do not mark a feature implemented until it is present and tested.
4. Avoid adding dependencies without documenting their license and installation requirements.

## Native build
Install Free Pascal and Lazarus LCL. Open `app/devpascalstudio.lpi` in Lazarus or run `lazbuild app/devpascalstudio.lpi`.

## Code conventions
- Use clear Pascal unit and type names.
- Keep UI code separate from compiler/process logic as features mature.
- Never block the UI with long-running tasks in production code.
- Report errors with actionable messages.
- Preserve Linux and Crostini compatibility.

## Changes
Use descriptive commit messages. Include test steps and update the development checklist when implementation status changes.
