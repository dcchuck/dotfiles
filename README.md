# dotfiles

Welcome to my `dotfiles`

* bin/setup to install everything
* Questions are [welcome](https://github.com/dcchuck/dotfiles/issues)

MacOS specific.

## Requirements

* Homebrew
* Apple Command Line Tools (`xcode-select --install`) for the app icon installer

## App icons

`bin/setup` also runs `bin/install-app-icons`. Run the latter on its own to
apply the white **A** to Claude, the white **O** to ChatGPT,
and the white **L** to Linear.
It finds installed apps in `/Applications` and `~/Applications`, skips missing
apps, and locates the icon files relative to the checkout (no username is embedded).

```sh
bin/install-app-icons --dry-run # Show the apps that will be changed
bin/install-app-icons           # Apply or reapply icons
bin/install-app-icons --restore # Remove custom icons and restore app defaults
```

The installer uses macOS Finder custom icons through `NSWorkspace`; it does not
replace resources inside the signed app bundle. Quit and reopen an app if its
running Dock icon has not refreshed. App updates may reset custom icons; rerun
the installer afterward. Apps must be writable by your user.
macOS may also require **System Settings > Privacy & Security > App Management**
permission for the app running the installer (for example, Terminal, Ghostty,
or ChatGPT). If an icon change is denied, enable that permission and retry.

The selected artwork is in `icons/anthropic-a-white.*`,
`icons/openai-o-white.*`, and `icons/linear-l-white.*`: SVG source, PNG preview, and multi-resolution ICNS
used by the installer. On another Mac, clone this repository and run
`bin/install-app-icons` (or `bin/setup` for the full dotfiles setup).

## Raycast

The desired application-launcher/opt-in-command configuration and app aliases
are recorded in [raycast/README.md](raycast/README.md) and `raycast/policy.json`.
Raycast setup is currently manual; `bin/setup` prints a checklist and the guide
path, but does not apply the preferences. The guide
records the remaining Web Searches limitation in Raycast 2.10.1.0.

## Ghostty

`bin/setup` links `ghostty.config` to Ghostty's macOS `config.ghostty` file.
It is safe to rerun this step: an existing correct link is retained, an empty
initial config is replaced, and a nonempty config or different link is preserved.

Edit `ghostty.config` and press Command-Shift-comma in Ghostty to reload it;
you do not need to rerun setup after config edits. Some settings, including the
titlebar style, apply only to new windows. The sample matches Terminal Basic
with Menlo at 11 points and Option as Meta.
