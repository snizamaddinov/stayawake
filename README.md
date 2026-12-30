# StayAwake

A small macOS menu bar app that keeps your Mac awake while background work runs, and dims the screen instead of letting the Mac sleep.

- Turns the screen brightness to zero after 1 to 30 idle minutes, and restores it when you return
- Can lock the screen when it dims, while your work keeps running
- Doesn't dim or lock while another app keeps the screen on, such as during a video or a call
- Pauses at 20% battery, so the Mac can sleep normally
- Has a command for scripts

## Install

```sh
brew install snizamaddinov/tap/stayawake
stayawake enable
```

Requires macOS 13 or later. Homebrew builds the app from source on your Mac.

## Use

Click the cup icon in the menu bar to turn StayAwake on or off, choose when to dim, and set **Lock When Idle** or **Start at Login**.

```sh
stayawake status
stayawake enable
stayawake disable
```

## Good to know

- **A dark screen is not a locked screen.** Turn on Lock When Idle, or press Control-Command-Q before you walk away.
- Closing the lid still puts a MacBook to sleep.
- Most external monitors stay bright. macOS only controls the brightness of built-in and Apple displays.
- macOS has no public API for dimming or locking, so StayAwake uses private ones that a macOS update could change.

## Uninstall

Turn off **Start at Login**, quit the app, then run `brew uninstall stayawake`.

## License

[MIT](LICENSE)
