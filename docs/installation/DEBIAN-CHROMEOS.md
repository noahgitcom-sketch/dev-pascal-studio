# Debian and ChromeOS Linux setup

DEV PASCAL Studio targets native Linux desktop environments. On Chromebooks, it runs inside the Linux development environment (Crostini), not as a native ChromeOS ARC application.

## Install development prerequisites

```bash
sudo apt update
sudo apt install fpc lazarus lcl-utils
```

If the GTK2 widgetset is not available in the installation, install the matching Lazarus LCL GTK2 package provided by your distribution.

## Build

From the repository root:

```bash
lazbuild --ws=gtk2 app/devpascalstudio.lpi
```

Or open `app/devpascalstudio.lpi` in the Lazarus IDE and press Build.

## Run

After a successful build:

```bash
./app/devpascalstudio
```

## Notes

- Linux package names can differ by Debian release.
- The IDE currently expects the FPC executable to be available as `fpc`; change it in Tools → Compiler Settings if necessary.
- The initial shell is a development build. It has not yet been certified against every Chromebook, CPU architecture, or Linux distribution.
