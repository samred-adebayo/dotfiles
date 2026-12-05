# dotfiles

My config files. GNU Stow links them into place, so the apps read them from
here and every change shows up in git.

| Folder   | Linked into  | What's in it                                       |
|----------|--------------|----------------------------------------------------|
| `config` | `~/.config/` | `nvim/`, `zed/`, `starship/`, `lazygit/`           |
| `home`   | `~`          | `.zshrc`, `.gitignore` (global git ignore list)    |

## Set up on a new Mac

```bash
brew install stow
git clone https://github.com/samred-adebayo/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow -t ~/.config config
stow -t ~ home
```

Then install the tools these configs use:

```bash
# shell: prompt, suggestions, highlighting, better ls, python versions
brew install starship zsh-autosuggestions zsh-syntax-highlighting eza pyenv
# neovim and the tools it calls (search, git UI, diffs, GitHub login)
brew install neovim ripgrep lazygit git-delta gh
# language servers neovim starts by itself
brew install bash-language-server vscode-langservers-extracted \
  dockerfile-language-server lua-language-server oxlint oxfmt \
  tailwindcss-language-server typescript yaml-language-server
# Go and its language server
brew install go && go install golang.org/x/tools/gopls@latest
# terminal font with icons
brew install --cask font-jetbrains-mono-nerd-font
```

The first time Neovim starts it downloads its few plugins (needs internet).
If that fails, it shows an error and the rest of the config still works;
restart Neovim once you're online.

`stow` creates links pointing into this repo: `~/.config/nvim` becomes a link
to `~/dotfiles/config/nvim`, `~/.zshrc` a link to `~/dotfiles/home/.zshrc`.
Where a folder already exists (like `~/.config/zed`, which also holds Zed's
own data), Stow links the files inside it one by one instead.

To remove the links again:

```bash
stow -D -t ~/.config config
stow -D -t ~ home
```

## Adding a new app

Put its folder in `config/` (or its dotfile in `home/`), then run the
matching `stow` command again.
