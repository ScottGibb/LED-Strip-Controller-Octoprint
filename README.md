# Octoprint LED Strip Controller Integration Script
<!-- markdown-link-check-disable -->
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0) [![MegaLinter](https://github.com/ScottGibb/LED-Strip-Controller-Octoprint/actions/workflows/mega_linter.yaml/badge.svg)](https://github.com/ScottGibb/LED-Strip-Controller-Octoprint/actions/workflows/mega_linter.yaml) [![release-please](https://github.com/ScottGibb/LED-Strip-Controller-Octoprint/actions/workflows/release_please.yaml/badge.svg)](https://github.com/ScottGibb/LED-Strip-Controller-Octoprint/actions/workflows/release_please.yaml)
<!-- markdown-link-check-enable -->
![Languages and Tools](docs/Languages_and_Tools.png)

## Summary

This repository contains the scripts necessary for the integration of the LED Strip Controller project into Octoprint. The architecture of the system is such that a Python Script is used to control the LEDs assigned to the 3D printer shelf over an IP socket. This Python script can be called directly
from the Telegram Plugin linked below, however, the Octolapse plugin does not interact with python scripts. Therefore basic bash scripts are used to call the python script and the bash script is called by Octolapse.

## Prepare the scripts for OctoPrint

Install Python 3.12+, Git and uv on the Pi. The service needs Git and uv
on its `PATH`. This repository pins the private `commitment-info` library
at `vendor/commitment-info`. As the service user, use a checkout with access
to that repository and run these commands after cloning or updating.

```sh
git submodule update --init --recursive
uv sync --locked
uv run --locked --offline src/main.py --version
```

The version check reads Git without contacting the controller. Repeat
`uv sync --locked` after dependency changes. The [Octolapse scripts](scripts/README.md)
use `uv run --locked --offline` so the launcher never needs to download packages
during a print. The controller still uses the local network to switch the lights.

For Telegram, replace the example directory with the absolute checkout path
and use `--on` or `--off` in place of `--version` for the two light commands.

```sh
uv run --locked --offline --directory /path/to/LED-Strip-Controller-Octoprint src/main.py --version
```

## System Architecture

The architecture of the system as of the 28/08/2023 is shown below:

![System Architecture](docs/System_Architecture.png)

## Repository Structure

At the moment the project requires the communications python code which is copied directly from the software repository, this should be replaced with a submodule in the future. Which uses Google Brotobuff for multiple language support.

## Octoprint Links

- [Octoprint](https://octoprint.org/)
- [Telegram Plugin](https://plugins.octoprint.org/plugins/telegram/)
- [Octolapse Plugin](https://plugins.octoprint.org/plugins/octolapse/)

## LED Strip Controller Repository Links

The rest of the LED Strip Controller project can be found at the following links:

- [Manifest](https://github.com/ScottGibb/LED-Strip-Controller-Manifest) This repository contains the manifest file for the LED Strip Controller project. Which allows the cloning of all the repositories in one go.
- [Hardware](https://github.com/ScottGibb/LED-Strip-Controller-Hardware) This repository contains the hardware design files for the LED Strip Controller project.
- [Firmware](https://github.com/ScottGibb/LED-Strip-Controller-Firmware) This repository contains the firmware for the LED Strip Controller project.
- [Software](https://github.com/ScottGibb/LED-Strip-Controller-Software) This repository contains the software for the LED Strip Controller project.
