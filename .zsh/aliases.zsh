# ~/.zsh/aliases.zsh

# ============================================
# Git Aliases
# ============================================
# Status & Info
alias gb='git branch'
alias gd='git diff'
alias gl='git log'
alias glo='git log --oneline --decorate --graph --all'
alias gs='git status'

# Remote
alias gp='git pull'

# Stage & Commit
alias gaa='git add --all'
alias gac='git add --all && git commit -m'
alias gca='git commit -a'
alias gcaa = 'git commit -a --amend'
alias gcaan = 'git commit -a --amend --no-edit'
alias gcam='git commit -am'

# Branch switching
alias gsw='git switch'                # switch to branch
alias gswc='git switch -c'            # switch to new branch
alias gsw-='git switch -'             # switch to previous branch

# File restore
alias gr='git restore'                # discard changes in working directory
alias grs='git restore --staged'      # unstage files
alias gr.='git restore .'             # discard all changes

# Deprecated (consider git switch and git restore)
alias gc='git checkout'
