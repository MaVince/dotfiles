#!/bin/bash
# ~/Projects/dotfiles/install.sh
# Terminal setup installation script

set -e

# ============================================
# Install Homebrew if not installed
# ============================================
if ! command -v brew &> /dev/null; then
    echo "🍺 Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH for Apple Silicon Macs
    if [[ -f /opt/homebrew/bin/brew ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
else
    echo "✅ Homebrew already installed"
fi

echo "🚀 Setting up terminal configuration..."

# Backup existing files if they exist
echo "📦 Backing up existing configs..."
mkdir -p ~/.backup
[ -f ~/.zshrc ] && cp ~/.zshrc ~/.backup/.zshrc.$(date +%Y%m%d_%H%M%S) || true
[ -f ~/.zsh/aliases.zsh ] && cp ~/.zsh/aliases.zsh ~/.backup/aliases.zsh.$(date +%Y%m%d_%H%M%S) || true
[ -f ~/.config/starship.toml ] && cp ~/.config/starship.toml ~/.backup/starship.toml.$(date +%Y%m%d_%H%M%S) || true

# ============================================
# Install nvm (Node Version Manager) if not installed
# ============================================
if [ ! -d "$HOME/.nvm" ]; then
    echo "📦 Installing nvm (Node Version Manager)..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
    
    # Source nvm for this script session
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    
    echo "✅ nvm installed"
else
    echo "✅ nvm already installed"
    # Source nvm for this script session if it exists
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" || true
fi

# ============================================
# Install latest LTS Node.js if nvm is available
# ============================================
if [ -s "$NVM_DIR/nvm.sh" ]; then
    # Ensure nvm is loaded
    \. "$NVM_DIR/nvm.sh"
    
    # Check if Node.js is already installed via nvm
    if ! command -v node &> /dev/null; then
        echo "📦 Installing latest LTS Node.js..."
        nvm install --lts
        nvm alias default lts/*
        echo "✅ Latest LTS Node.js installed"
    else
        echo "✅ Node.js already installed via nvm"
        echo "💡 Current version: $(node --version)"
        echo "💡 To install/update to latest LTS, run: nvm install --lts"
    fi
fi

# Copy config files (preserving directory structure)
echo "📋 Copying config files..."
cp .zshrc ~/.zshrc
mkdir -p ~/.zsh
cp .zsh/aliases.zsh ~/.zsh/aliases.zsh
mkdir -p ~/.config
cp starship.toml ~/.config/starship.toml

# ============================================
# Install pipx if not installed
# ============================================
if ! command -v pipx &> /dev/null; then
    echo "📦 Installing pipx..."
    brew install pipx
    pipx ensurepath
    echo "💡 Note: You may need to restart your terminal or run 'source ~/.zshrc' for pipx to be available"
else
    echo "✅ pipx already installed"
    # Ensure pipx is in PATH
    pipx ensurepath || true
fi

# ============================================
# Install aws-okta-processor if not installed
# ============================================
if ! command -v aws-okta-processor &> /dev/null; then
    echo "🔐 Installing aws-okta-processor..."
    pipx install aws-okta-processor
    echo "💡 To upgrade later, run: pipx upgrade aws-okta-processor"
else
    echo "✅ aws-okta-processor already installed"
fi

# ============================================
# Create AWS credentials file template
# ============================================
if [ ! -f ~/.aws/credentials ]; then
    echo "📝 Creating AWS credentials file template..."
    mkdir -p ~/.aws
    cat > ~/.aws/credentials << 'EOF'
# AWS Credentials File
# This file is managed by aws-okta-processor
# Add your profiles here as needed
# 
# Example:
# [default]
# aws_access_key_id = YOUR_ACCESS_KEY
# aws_secret_access_key = YOUR_SECRET_KEY
EOF
    echo "✅ Created ~/.aws/credentials template"
    echo "💡 Edit ~/.aws/credentials to add your AWS profiles"
else
    echo "✅ AWS credentials file already exists"
fi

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

echo ""
echo "✅ Installation complete!"
echo ""
echo "📝 Next steps:"
echo "1. Set your terminal font to 'FiraCode Nerd Font'"
echo "2. Restart your terminal or run: source ~/.zshrc"
echo "3. Configure AWS credentials in ~/.aws/credentials if needed"
echo "4. Test aws-okta-processor: aws sts get-caller-identity"
echo "5. Verify Node.js: node --version (should show LTS version)"

