# dotfiles

My dotfiles, managed with [chezmoi](https://www.chezmoi.io/).

## Prerequisites

Install these locally before `chezmoi apply` (macOS / Homebrew).

```bash
brew install chezmoi git mise pyenv neovim im-select pyright
```

| Tool | Used by |
| --- | --- |
| `chezmoi`, `git` | dotfiles management, zsh prompt, Neovim plugin manager (pckr.nvim) |
| `mise`, `pyenv` | `eval "$(mise activate zsh)"` / `pyenv init` in `.zshrc` |
| `neovim` (0.11+) | `vim.system` and `vim.lsp.enable` |
| `im-select` | switch to the ASCII input source on leaving insert mode (macOS) |
| `pyright` | Neovim LSP (`pyright-langserver`) |
| `node` (via mise or Volta) | Neovim plugins that run `npm install` at build time |

Installed separately (not via Homebrew): [Volta](https://volta.sh/), [Rust (rustup)](https://rustup.rs/), [Google Cloud SDK](https://cloud.google.com/sdk/docs/install), [Terraform](https://developer.hashicorp.com/terraform/install), Rancher Desktop.

If the ASCII input source is not `com.apple.keylayout.ABC`, run `im-select` to check the current ID and update `ascii_source` in `private_dot_config/nvim/lua/options.lua`.

## Setup

```bash
chezmoi init <repo-url>
chezmoi apply
```

## What's Included

- **zsh** - mise, pyenv, Volta, Google Cloud SDK, Terraform completion, Rust, git prompt/completion
- **Vim** - 2-space indent (gvim: molokai theme)
- **Neovim** - pckr.nvim, kanagawa theme, 4-space indent, pyright LSP, im-select
- **Git** - global gitignore
- **Ghostty** - terminal config
- **Claude Code / Codex** - user-level settings, rules, skills

## Usage

```bash
chezmoi apply          # Apply dotfiles
chezmoi diff           # Preview changes
chezmoi add ~/.somerc  # Track a new dotfile
chezmoi re-add ~/.zshrc  # Sync home directory changes back
```

## References

* [cmux config](https://cmux.com/ja/docs/configuration)
* [Ghostty config](https://ghostty.org/docs/config/reference)

