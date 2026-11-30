# The Riftbreaker runtime image

This Linux amd64 image runs EXOR Studios' Windows dedicated server under Wine.
It contains the Pelican launcher and its settings renderer. The companion egg
installs Steam app `4114030` directly into the Wings server volume. The image
contains no game executable, depot files, credentials, or world data.

## Install and start

The image extends Pelican's Wine staging image at the digest in the Dockerfile.
The launcher and Python renderer are root-owned. Wings starts the launcher as
its unprivileged server user from `/usr/local/libexec/riftbreaker`. The launcher
uses Python isolated mode to read settings, writes the managed config in the
server volume, and runs `DedicatedServer.exe` in headless mode. Game files,
configuration, saves and the Wine prefix stay in the volume.

On the first start, Winetricks provisions VC++ 2022 and D3DCompiler 47 in the
persistent 64-bit prefix. The launcher marks the prefix ready only after the
prerequisites complete. Later starts reuse it. This step may take several
minutes and needs access to the dependency download sources.

Steam installs the tool using app ID `4114030`. Steam mode runs with the
game identity `780310`. It checks or creates matching `steam_appid.txt`
files in the install root and binary directory and adds the install root
to the Wine DLL search path so that Steamworks can initialize. Direct IP
mode requires primary allocation `6321`. The game startup log supplies the
connection identity for the selected mode.

## Reproduce the image checks

From this repository root on Linux amd64, run:

```sh
docker build --platform linux/amd64 -t riftbreaker-yolk:review games/riftbreaker
docker run --rm --network none --read-only --user 1000:1000 \
  --entrypoint /bin/bash riftbreaker-yolk:review -euc '
    cd /usr/local/libexec/riftbreaker
    test -x riftbreaker-start.sh
    test -r configure_riftbreaker.py
    test ! -w .
    test ! -w riftbreaker-start.sh
    test ! -w configure_riftbreaker.py
    command -v wine winepath winetricks timeout python3
    bash -n riftbreaker-start.sh
  '
```

The companion egg validation covers cold installation, variable validation
and export. A trial on Panel 1.0.0-rc.4 and Wings 1.0.0-rc.3 verified game
startup, empty-world pause, reopening the same campaign, and a real client
join by Steam ID using a locally built image. The public in-game listing,
offsite Direct IP, and those runtime checks against the Pelican-published
image still need acceptance.

See [EXOR's dedicated server setup guide](https://www.exorstudios.com/blog/rb-dedicated-setup)
for the documented headless options. OpenAI Codex assisted with implementation,
tests and documentation under the submitting operator's direction.
