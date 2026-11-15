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

### Create HomeBrew file packages snapshot
```bash
brew bundle dump --file=./Brewfile 

```
### Usage this snapshot to a fresh machine
```bash
brew bundle --file=~/Brewfile
```
