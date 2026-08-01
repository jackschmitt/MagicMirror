# Setup notes (Raspberry Pi 3B+, 32-bit Raspbian Bullseye)

This fork runs in **server + kiosk-browser** mode instead of Electron. A few
things on this hardware/OS combo forced that:

- NodeSource dropped 32-bit ARM (`armhf`) support entirely, so Node is
  installed via [nvm](https://github.com/nvm-sh/nvm) instead of apt, using the
  official `linux-armv7l` builds from nodejs.org.
- Electron has no prebuilt binary for 32-bit ARM past the version this repo
  requires (it's an optional dependency for exactly this reason), so `npm
install` skips it silently. The mirror runs `node ./serveronly` and a
  Chromium kiosk window points at `http://localhost:8080` instead.
- The `weather` module defaults to OpenWeatherMap's "One Call 3.0" API, which
  needs a different subscription than the classic free-tier endpoint. This
  config pins `apiVersion: "2.5"` and `weatherEndpoint: "/weather"` /
  `"/forecast"` to use the classic endpoint instead.

## Files in this directory

- `magicmirror.service` — systemd unit that runs the MagicMirror server on
  boot. Install with:
  ```bash
  sudo cp setup/magicmirror.service /etc/systemd/system/
  sudo systemctl daemon-reload
  sudo systemctl enable --now magicmirror.service
  ```
  Update the `ExecStart` and `PATH` lines to match your nvm Node version.
- `lxde-autostart` — goes at `~/.config/lxsession/LXDE-pi/autostart`. Disables
  screen blanking and launches `scripts/start_kiosk.sh` once the desktop
  loads.
- `../scripts/start_kiosk.sh` — waits for the server to respond, clears
  Chromium's "restore pages?" crash bubble (from hard power-offs), then opens
  Chromium in kiosk mode.

## Config

Copy `config/config.js.sample` to `config/config.js` and
`config/custom.css.sample` to `config/custom.css`, then drop in your own
OpenWeatherMap API key. Both are gitignored so your key never gets committed.
