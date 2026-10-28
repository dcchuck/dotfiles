# dotfiles

Welcome to my `dotfiles`

* bin/setup to install everything
* Questions are [welcome](https://github.com/dcchuck/dotfiles/issues)

MacOS specific.

## Requirements

* Homebrew

## Ghostty

`bin/setup` links `ghostty.config` to Ghostty's macOS `config.ghostty` file.
It is safe to rerun this step: an existing correct link is retained, an empty
initial config is replaced, and a nonempty config or different link is preserved.

Edit `ghostty.config` and press Command-Shift-comma in Ghostty to reload it;
you do not need to rerun setup after config edits. Some settings, including the
titlebar style, apply only to new windows. The sample matches Terminal Basic
with Menlo at 11 points and Option as Meta.
