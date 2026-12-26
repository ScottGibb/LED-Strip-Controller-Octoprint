# Octolapse light controls

Complete the [OctoPrint setup](../README.md#prepare-the-scripts-for-octoprint)
as the service user. Configure Octolapse with the absolute paths to
`TurnOnLights.sh` and `TurnOffLights.sh`. Both scripts are executable in Git.

Each script runs `uv` from the project root, even when Octolapse starts it
elsewhere. The service must be able to find `uv` on its `PATH`.

The wrappers suppress controller errors so a lighting failure does not interrupt
the timelapse. To check the environment without switching the lights, run the
following command from the project root as the service user.

```sh
uv run --locked --offline src/main.py --version
```
