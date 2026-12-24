# Octoprint LED Strip Controller Integration Script
<!-- markdown-link-check-disable -->
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0) [![MegaLinter](https://github.com/ScottGibb/LED-Strip-Controller-Octoprint/actions/workflows/mega_linter.yaml/badge.svg)](https://github.com/ScottGibb/LED-Strip-Controller-Octoprint/actions/workflows/mega_linter.yaml) [![release-please](https://github.com/ScottGibb/LED-Strip-Controller-Octoprint/actions/workflows/release_please.yaml/badge.svg)](https://github.com/ScottGibb/LED-Strip-Controller-Octoprint/actions/workflows/release_please.yaml)
<!-- markdown-link-check-enable -->
![Languages and Tools](docs/Languages_and_Tools.png)

## Summary

This repository contains the scripts necessary for the integration of the LED Strip Controller project into Octoprint. The architecture of the system is such that a Python Script is used to control the LEDs assigned to the 3D printer shelf over an IP socket. This Python script can be called directly
from the Telegram Plugin linked below, however, the Octolapse plugin does not interact with python scripts. Therefore basic bash scripts are used to call the python script and the bash script is called by Octolapse.

## Prepare the scripts for OctoPrint

On the build machine, install the tool once with uv, Python 3.12 or newer and Git read access to the private repository.

```sh
uv tool install --reinstall 'git+https://github.com/ScottGibb/commitment-info.git@94ddda8df4a0da938939c93d10f36bdbf350432f'
```

With `commitment-stamp` on your PATH, run this from the checkout root before **every** copy or installation.

```sh
uv run --locked commitment-stamp
```

Stop if the command fails, even if an older stamp exists. After success, copy `src` (including the ignored `src/git-info.json`) and `scripts` together. Run the command again after edits.

On the Pi, run `python3 src/main.py --version` to see the release, Git description, full commit hash, commit date and author without contacting the controller. Interactive runs also log this at startup. Missing or unreadable metadata gives `Git metadata unavailable` and does not block light control. The deployed scripts need no Git, uv or credentials. The Octolapse wrappers always switch the lights and ignore arguments.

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
