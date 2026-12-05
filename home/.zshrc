# ------------ homebrew ------------
eval "$(/opt/homebrew/bin/brew shellenv)"


# ------------ golang ------------
export PATH=$PATH:$HOME/go/bin


# ------------ tailwindcss cli (for use with non-js apps eg: golang) ------------
export PATH=$PATH:~/.tailwindcss/bin


# ------------ zsh commands suggestions and highlighting ------------
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh


# ------------ starship ------------
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
eval "$(starship init zsh)"


# ------------ lazygit ------------
# On a Mac lazygit looks in ~/Library/Application Support/lazygit. Use
# ~/.config/lazygit like the other apps (the file lives in ~/dotfiles).
export LG_CONFIG_FILE="$HOME/.config/lazygit/config.yml"


# ------------ history setup ------------
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify
# ------------ completion using arrow keys (based on history) ------------
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward


#------------ python pyenv setup ------------
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"


# ------------ Eza (better ls) -------------
alias ls="eza --icons=always"


# ------------ Google Cloud CLI ------------
# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/red/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/red/google-cloud-sdk/path.zsh.inc'; fi
# The next line enables shell command completion for gcloud.
if [ -f '/Users/red/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/red/google-cloud-sdk/completion.zsh.inc'; fi


#  ------------ auto start zellij in ghostty terminal ------------
if [[ -z "$ZELLIJ" ]] && [[ -z "$SSH_CONNECTION" ]] && [[ -n "$GHOSTTY_RESOURCES_DIR" ]]; then
    if [[ "$ZELLIJ_AUTO_ATTACH" == "true" ]]; then
        zellij attach -c
    else
      # oss being my personal workspace (if renamed oss wil need to be updated)
      zellij attach oss
    fi

    if [[ "$ZELLIJ_AUTO_EXIT" == "TRUE" ]]; then
        exit
    fi
fi


# Added by the Postman CLI installer
export PATH='/Users/red/.local/bin':"$PATH"


# Vite+ bin (https://viteplus.dev)
. "/Users/red/.config/vite-plus/env"
