#!/bin/bash
# Quick backup script - copies current configs to dotfiles repo

cd ~/Projects/dotfiles

echo "📦 Backing up terminal configuration..."

# Copy current config files (preserving directory structure)
cp ~/.zshrc .
mkdir -p .zsh
cp ~/.zsh/aliases.zsh .zsh/aliases.zsh
cp ~/.config/starship.toml .

# Show what changed
echo ""
echo "📋 Files updated:"
git status --short

echo ""
echo "✅ Backup complete!"
echo "💡 Run 'git add . && git commit -m \"Update config\" && git push' to save changes"

