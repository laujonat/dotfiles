# dotfiles

macOS dotfiles for zsh, Neovim (LazyVim), tmux, Ghostty, and git.

## Setup

### Fresh machine

```bash
git clone -b recover-nvim git@github.com:laujonat/dotfiles.git ~/dev/dotfiles
cd ~/dev/dotfiles && ./install
```

Or use the bootstrap script (handles clone-or-pull automatically):

```bash
curl -fsSL https://raw.githubusercontent.com/laujonat/dotfiles/recover-nvim/bootstrap | bash
```

### Existing clone (update)

```bash
cd ~/dev/dotfiles && git pull --rebase && ./install
```

### After install

Add your identity to `~/.gitconfig.local` (not committed):

```bash
cp git/.gitconfig.local.example ~/.gitconfig.local
$EDITOR ~/.gitconfig.local
```

Then restart your shell:

```bash
exec $SHELL -l
```

---

## What gets symlinked

| Tool | Config | Target |
|------|--------|--------|
| zsh | `zsh/.zshrc`, `.zshenv`, `.zprofile` | `~/` |
| git | `git/.gitconfig`, `.gitignore_global` | `~/` |
| tmux | `tmux/.tmux.conf`, `.tmux.conf.local` | `~/` |
| Neovim | `nvim/` | `~/.config/nvim/` |

The `install` script skips any tool not found on the system.

---

## Structure

```
install                  ← top-level bootstrap (run this)
bootstrap                ← clone-or-pull + install (for curl one-liner)
scripts/
  install-zsh
  install-git
  install-tmux
  install-nvim           ← also bootstraps lazy.nvim on first run
zsh/                     ← zsh config + Antidote plugins
git/                     ← gitconfig, gitignore_global, local.example
tmux/                    ← tmux.conf + local overrides + cheatsheet
nvim/                    ← LazyVim (Lua): LSP for JS/TS/Python, Catppuccin Mocha
aliases/                 ← shell aliases (network, process utils)
archive/                 ← retired configs (bash, kitty, nvim-vimscript)
```

---

## Neovim

Built on [LazyVim](https://lazyvim.org). On first run `scripts/install-nvim` bootstraps `lazy.nvim` and syncs all plugins headlessly.

**LSPs:** `ts_ls` (TypeScript/JS), `pyright` (Python), `eslint`  
**Theme:** Catppuccin Mocha  
**GUI:** Neovide (configured in `nvim/lua/plugins/neovide.lua`)

---

## Shell (zsh)

Plugin manager: [Antidote](https://getantidote.github.io/)  
Prompt: [Purity](https://github.com/therealklanni/purity)  
Machine-specific config goes in `~/.zsh_personal` (not committed).  
Secrets go in `~/.zsh_private` (not committed).
