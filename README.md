# custom-dev-env

Personal dev environment: custom scripts, git config, shell config.

## Layout

```
bin/          # executables (symlinked to ~/.local/bin by install.sh)
git/          # git config snippets (included from ~/.gitconfig)
bash/         # shell config (sourced from ~/.zshrc)
install.sh    # one-shot host setup
```

## Install

```bash
cd ~/dev/custom-dev-env
./install.sh
```

Re-run after adding new scripts or config snippets.

## Scripts

### git restack

Rebase current branch onto an updated remote branch (handles force-pushed upstreams).

```bash
git restack origin/main
git restack origin/feature-a
git restack origin/feature-a -n 2   # fallback: replay last N commits
```
