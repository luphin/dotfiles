# Instructions

## install.sh

```bash 
# permissions
chmod +x install.sh

./install.sh
```


## Firefox customization

Go to `about:profile` and look for the files routes, then create direcory `chrome` inside.  
Before that use `ln -s ~dotfiles/firefox/userChrome.css [<route>/chrome/]` to create a link


## Docs

### Homebrew

- `Brewfile` → core: shell + everything Neovim needs. Always install this one.
- `Brewfile.extras` → machine-specific stuff (emacs, qmk, containers, terminals...). Uncomment what you need.

```bash
# Fresh machine
brew bundle --file=~/dotfiles/Brewfile
brew bundle --file=~/dotfiles/Brewfile.extras   # optional

# See what's installed but not listed in either file (don't `dump` over Brewfile)
cat Brewfile Brewfile.extras | brew bundle cleanup --file=-
```
