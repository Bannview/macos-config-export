Use this repository as the source of truth for restoring a macOS terminal and editor setup onto a new machine.

Goals:

- Install the required apps and CLI tools from `Brewfile`
- Copy the exported files from `files/home/` into the target user's home directory
- Preserve backups of any existing files before overwriting them
- Point out every placeholder that still needs manual input
- Verify the setup at the end

Important constraints:

- Do not overwrite existing files without creating a timestamped backup first
- Treat this repo as a portable template, not a literal machine clone
- Replace placeholders like `REPLACE_ME`, `you@example.com`, and `Your Name` only after confirming values
- Do not attempt to recover secrets from history or system keychains unless explicitly asked

Install steps:

1. Confirm Homebrew is installed. If not, install it first.
2. Run `brew bundle --file Brewfile`.
3. Review `files/home/.zshrc`, `files/home/.gitconfig`, and `files/home/Library/Preferences/aerc/accounts.conf` for placeholders.
4. Copy `files/home/` into `$HOME/` while preserving permissions where sensible.
5. Ensure `~/.local/bin/aerc-ghostty` and `~/.local/bin/aerc-gmail-pass` are executable.
6. Run `$(brew --prefix)/opt/fzf/install --all` if the shell integration files are missing.
7. Reload shell config with `exec zsh`.
8. Verify:
   - `ghostty` launches and loads the config
   - `aerospace --version` works
   - `nvim` starts without config errors
   - `tmux source-file ~/.tmux.conf` succeeds
   - `aerc` opens after account placeholders are filled in

Expected output:

- A short summary of what was installed
- A list of files copied
- Any placeholders still requiring manual values
- Any verification failures with the exact command and error
