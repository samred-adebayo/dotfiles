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
