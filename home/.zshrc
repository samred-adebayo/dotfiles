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
# Commands kept on disk (SAVEHIST) and in memory (HISTSIZE). HISTSIZE must be
# at least SAVEHIST, or hist_expire_dups_first below can't do its job.
SAVEHIST=10000
HISTSIZE=10000
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify
# ------------ completion using arrow keys (based on history) ------------
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward


#------------ python pyenv setup ------------
# (only if pyenv is installed, so a new Mac doesn't print an error)
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
if command -v pyenv >/dev/null; then eval "$(pyenv init - zsh)"; fi


# ------------ Eza (better ls) -------------
alias ls="eza --icons=always"


# ------------ Google Cloud CLI ------------
# The next line updates PATH for the Google Cloud SDK.
if [ -f "$HOME/google-cloud-sdk/path.zsh.inc" ]; then . "$HOME/google-cloud-sdk/path.zsh.inc"; fi
# The next line enables shell command completion for gcloud.
if [ -f "$HOME/google-cloud-sdk/completion.zsh.inc" ]; then . "$HOME/google-cloud-sdk/completion.zsh.inc"; fi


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
export PATH="$HOME/.local/bin:$PATH"


# Vite+ bin (https://viteplus.dev)
# (only if Vite+ is installed, so a new Mac doesn't print an error)
if [ -f "$HOME/.config/vite-plus/env" ]; then . "$HOME/.config/vite-plus/env"; fi


# ghostrider: grd on PATH only inside ghostrider projects (a folder with .grd/mode.yaml, or below
# one; not just .grd/, because ~/.grd holds the activity log). Does nothing if the ghostrider
# checkout isn't on this Mac.
_grd_path() {
  local bin=$HOME/projects/oss-personal/ghostrider/bin d=$PWD
  path=(${path:#$bin})
  [[ -x $bin/grd ]] || return
  while [[ $d != / ]]; do
    [[ -f $d/.grd/mode.yaml ]] && { path=($bin $path); return; }
    d=${d:h}
  done
}
autoload -Uz add-zsh-hook
add-zsh-hook chpwd _grd_path
_grd_path
