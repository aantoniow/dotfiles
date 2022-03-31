# Dotfiles

Remember that there is a quick way of syncing any kind of machine to this set of configurations ->> [Gnu-stow](https://www.gnu.org/software/stow/)

### Installation
```
brew install stow
sudo apt-get install stow
```

### Default Usage

```
stow vim zsh tmux bash alacritty
```
CommandName package(s). Packages by default will be linked to parent directory, so if I'm in `~/dotfiles`, it will target `~` ($HOME) directory.
