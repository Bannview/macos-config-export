# macOS Config Export

This repo is a portable copy of the custom setup from one machine, organized so it can be restored on another Mac.

Included:

- AeroSpace config
- Ghostty config
- Neovim config
- zsh, tmux, git, and Oh My Posh theme config
- Karabiner config
- spotify-player config
- aerc config and helper scripts

Safety notes:

- Secrets have been replaced with placeholders before publishing.
- Some personal paths were converted to `$HOME`-relative paths.
- Before using this on a new machine, search for `REPLACE_ME`, `you@example.com`, and `Your Name`.

Repo layout:

- `files/home/`: files that should live under `$HOME`
- `scripts/install.sh`: copies the exported files into place
- `Brewfile`: suggested packages and apps to install first
- `AGENT_INSTALL_PROMPT.md`: prompt you can hand to an agent to restore the setup

Suggested restore flow:

1. Install Homebrew.
2. Run `brew bundle --file Brewfile`.
3. Review placeholders in `files/home/`.
4. Run `./scripts/install.sh`.
5. Reload shell and app configs.
