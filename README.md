# Terminal Configuration

My zsh terminal setup with Starship prompt.

## What's included

- **Starship Prompt** - Fast, customizable prompt with Catppuccin Mocha theme
- **zsh-autosuggestions** - Command suggestions from history
- **zsh-syntax-highlighting** - Syntax highlighting
- **Git aliases** - Modern git aliases using `git switch` and `git restore`

## Installation

On a new machine:

```bash
git clone https://github.com/yourusername/dotfiles.git ~/Projects/dotfiles
cd ~/Projects/dotfiles
./install.sh
source ~/.zshrc
```

## Manual Installation

If you prefer manual setup:

1. Install Starship: `brew install starship` or `curl -sS https://starship.rs/install.sh | sh`
2. Install plugins:
   ```bash
   mkdir -p ~/.zsh
   git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
   git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.zsh/zsh-syntax-highlighting
   ```
3. Install FiraCode Nerd Font: `brew install --cask font-fira-code-nerd-font`
4. Copy config files:
   ```bash
   cp .zshrc ~/.zshrc
   cp .zsh/aliases.zsh ~/.zsh/aliases.zsh
   cp starship.toml ~/.config/starship.toml
   ```
5. Set terminal font to "FiraCode Nerd Font"
6. Restart terminal or run `source ~/.zshrc`

## Files

- `.zshrc` - Main zsh configuration
- `.zsh/aliases.zsh` - Git aliases
- `starship.toml` - Starship prompt configuration
- `install.sh` - Automated installation script
- `backup.sh` - Quick backup script

## Updating

To update your backup after making changes:

```bash
cd ~/Projects/dotfiles
./backup.sh
git add .
git commit -m "Update terminal config"
git push
```

Or manually:
```bash
cd ~/Projects/dotfiles
cp ~/.zshrc .
cp ~/.zsh/aliases.zsh .zsh/aliases.zsh
cp ~/.config/starship.toml .
git add .
git commit -m "Update terminal config"
git push
```

