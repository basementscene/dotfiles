# dotfiles

My Mac setup: apps (Brewfile) and shell config (.zshrc), managed with [chezmoi](https://www.chezmoi.io).

## New Mac

curl -fsSL https://raw.githubusercontent.com/basementscene/dotfiles/main/bootstrap.sh | bash

Before running: in System Settings → Privacy & Security → App Management,
allow your terminal app, so Homebrew can install and update apps.

If an app is already installed outside Homebrew, `brew bundle` stops on it.
Delete the app (or run `brew install --cask --adopt <name>`) and re-run.

## Day to day

- New app: add it to `Brewfile`, then `brew bundle --file=Brewfile`
- Edit config: `chezmoi edit ~/.zshrc`, then `chezmoi apply`
- Save changes: `chezmoi cd`, then `git add -A && git commit -m "..." && git push`

## What's here

| File | Purpose |
|---|---|
| `Brewfile` | Apps and command-line tools |
| `dot_zshrc` | Becomes `~/.zshrc` |
| `bootstrap.sh` | One-command setup for a new Mac |
| `.chezmoiignore` | Repo-only files, not copied to home |
