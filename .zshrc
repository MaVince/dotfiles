# ============================================
# nvm (Node Version Manager)
# ============================================
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Created by `pipx` on 2025-11-11 21:15:25
export PATH="$PATH:/Users/malviar/.local/bin"

# ============================================
# Starship Prompt
# ============================================
eval "$(starship init zsh)"

# ============================================
# Zsh Plugins
# ============================================
# Autosuggestions (suggests commands from history)
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting (must be last)
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ============================================
# Aliases
# ============================================
if [[ -r ~/.zsh/aliases.zsh ]]; then
    source ~/.zsh/aliases.zsh
fi