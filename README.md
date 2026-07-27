# dotfiles

Personal dotfiles for Windows (Git Bash), macOS, and Linux.

## Structure

```
dotfiles/
├── .bash_profile       # bash — sourced from ~/.bash_profile
├── .bashrc             # bash — sourced from ~/.bashrc
├── .zprofile           # zsh  — sourced from ~/.zprofile  (macOS / Linux)
├── .zshrc              # zsh  — sourced from ~/.zshrc     (macOS / Linux)
├── .gitconfig.alias    # git aliases — included in ~/.gitconfig
├── .minttyrc           # Mintty terminal settings         (Windows)
├── scripts/            # shell scripts (linked to ~/.bash_script)
├── mac/                # macOS-specific config
├── linux/              # Linux-specific config
├── windows/            # Windows Git Bash-specific config
└── setup.sh            # setup script
```

## Setup

```bash
git clone https://github.com/watanabe1115/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash setup.sh
```

Restart your terminal after running setup.

## What setup.sh does

- Appends `source` lines to `~/.bash_profile` and `~/.bashrc`
- On macOS / Linux: also appends to `~/.zprofile` and `~/.zshrc`
- Adds an `[include]` entry for `.gitconfig.alias` in `~/.gitconfig`
- Creates symlink `~/.bash_script` → `dotfiles/scripts/`
- On Windows: creates symlink `~/.minttyrc` → `dotfiles/.minttyrc`

Running setup.sh multiple times is safe — existing entries are skipped.
