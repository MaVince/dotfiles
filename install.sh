#!/bin/bash
# ~/Projects/dotfiles/install.sh
# Terminal setup installation script

set -e

echo "🚀 Setting up terminal configuration..."

# Backup existing files if they exist
echo "📦 Backing up existing configs..."
mkdir -p ~/.backup
[ -f ~/.zshrc ] && cp ~/.zshrc ~/.backup/.zshrc.$(date +%Y%m%d_%H%M%S) || true
[ -f ~/.zsh/aliases.zsh ] && cp ~/.zsh/aliases.zsh ~/.backup/aliases.zsh.$(date +%Y%m%d_%H%M%S) || true
[ -f ~/.config/starship.toml ] && cp ~/.config/starship.toml ~/.backup/starship.toml.$(date +%Y%m%d_%H%M%S) || true

# Copy config files (preserving directory structure)
echo "📋 Copying config files..."
cp .zshrc ~/.zshrc
mkdir -p ~/.zsh
cp .zsh/aliases.zsh ~/.zsh/aliases.zsh
mkdir -p ~/.config
cp starship.toml ~/.config/starship.toml

# Install Starship if not installed
if ! command -v starship &> /dev/null; then
    echo "⭐ Installing Starship..."
    curl -sS https://starship.rs/install.sh | sh
fi

# Install zsh plugins if not installed
if [ ! -d ~/.zsh/zsh-autosuggestions ]; then
    echo "💡 Installing zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
fi

if [ ! -d ~/.zsh/zsh-syntax-highlighting ]; then
    echo "🎨 Installing zsh-syntax-highlighting..."
    git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.zsh/zsh-syntax-highlighting
fi

# Install Nerd Font (FiraCode)
if [[ "$OSTYPE" == "darwin"* ]]; then
    if ! brew list --cask font-fira-code-nerd-font &> /dev/null 2>&1; then
        echo "🔤 Installing FiraCode Nerd Font..."
        brew install --cask font-fira-code-nerd-font
    fi
fi

echo "✅ Installation complete!"
echo ""
echo "📝 Next steps:"
echo "1. Set your terminal font to 'FiraCode Nerd Font'"
echo "2. Restart your terminal or run: source ~/.zshrc"

