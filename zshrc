export PATH="$HOME/.local/bin:$PATH"

# bun completions
[ -s "/Users/ryanshankar/.bun/_bun" ] && source "/Users/ryanshankar/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="/Applications/WezTerm.app/Contents/MacOS:$PATH"
# WezTerm CLI
export PATH="/Applications/WezTerm.app/Contents/MacOS:$PATH"

# Starship prompt
eval "$(starship init zsh)"

# Fastfetch alias
alias neofetch="fastfetch"

# Zsh autosuggestions
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"

# Better directory navigation
eval "$(zoxide init zsh)"

# Fuzzy search keybindings
source <(fzf --zsh)

# Terminal aliases
alias ls="eza --icons"
alias ll="eza -lah --icons --git"
alias tree="eza --tree --icons --level=3"

# Back up all development configurations
backup-dotfiles() {
    local backup="$HOME/Documents/dotfiles-backup/$(date +%Y-%m-%d_%H-%M-%S)"

    mkdir -p "$backup" || return 1

    cp -p ~/.wezterm.lua "$backup/wezterm.lua" || return 1
    cp -p ~/.zshrc "$backup/zshrc" || return 1
    cp -p ~/.tmux.conf "$backup/tmux.conf" || return 1
    cp -p ~/.config/starship.toml "$backup/starship.toml" || return 1
    cp -Rp ~/.config/nvim "$backup/nvim" || return 1

    echo "Backup saved to: $backup"
    open "$backup"
}

# Zsh syntax highlighting
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Disable path underlining
ZSH_HIGHLIGHT_STYLES[path]=none
ZSH_HIGHLIGHT_STYLES[path_prefix]=none
