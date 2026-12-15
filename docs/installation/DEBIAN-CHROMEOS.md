# Debian and ChromeOS Linux installation and development

DEV PASCAL Studio is a native Linux desktop application. On Chromebooks, it runs inside the ChromeOS Linux development environment (Crostini), not as an Android APK or native ChromeOS ARC application.

## 0. Install Git and Make

On a fresh Crostini container, install the basic tools if they are not already present:

```bash
sudo apt update
sudo apt install -y git make
```

Clone the repository if you have not already:

```bash
git clone https://github.com/noahgitcom-sketch/dev-pascal-studio.git
cd dev-pascal-studio
```

## 1. Install development prerequisites

From the repository root, run:

```bash
make install-deps
```

The helper uses Debian/Ubuntu packages to install:
- Free Pascal compiler.
- Lazarus IDE/LCL.
- Lazarus command-line build tools.
- GTK2 LCL widgetset backend.

The GTK2 backend is an explicit dependency for the current `--ws=gtk2` build target.

## 2. Build and launch

```bash
make build
make run
```

Or build directly:

```bash
lazbuild --ws=gtk2 app/devpascalstudio.lpi
./app/devpascalstudio
```

## 3. Create and install a local Debian package

```bash
make package-deb
```

This creates an architecture-specific package inside `dist/`. Install it with apt, replacing the filename with the exact one generated on your machine:

```bash
sudo apt install ./dist/dev-pascal-studio_0.1.0_$(dpkg --print-architecture).deb
```

To remove the package:

```bash
sudo apt remove dev-pascal-studio
```

## 4. Run the installed application

After installation, launch **DEV PASCAL Studio** from the Linux apps launcher, or run:

```bash
dev-pascal-studio
```

## Notes and limitations

- Debian package names and available widgetsets can vary by Debian release.
- Debian 13 (trixie) provides the GTK2 LCL backend through the `lcl-gtk2` package.
- The initial package depends on the GTK2 runtime and is intended for Debian-family systems.
- The first version is an early development build. It has not yet been certified on every Chromebook, CPU architecture, or Linux distribution.
- For Chromebook shared folders, first enable Linux access to the required folder in ChromeOS Files.
- If the app fails to launch, run `dev-pascal-studio` from the Linux Terminal and retain the error output for troubleshooting.
