# Getting started

## 1. Clone repo to home directory
`git clone https://github.com/npearson72/dots.git ~/.dots && cd ~/.dots`

**Note:** Once you've cloned with `https` to reset the git remote url to `ssh` do:

`git remote set-url origin git@github.com:npearson72/dots.git`

## 2. Setup an .env file
`cp .env_example .env`

## 3. To install

#### To install everything
`sh ./install.sh`

**Note:** On a brand new machine the first run stops early, right after the zsh role sets up your `.zshrc`. Restart your terminal, then run `sh ./install.sh` again to finish the rest (neovim, mac_os, post_build).

#### To install specific features
`sh ./install.sh --tags x,y,z`

## 4. Install Alacritty manually

Homebrew disabled the Alacritty cask (it fails the macOS Gatekeeper check), so it has to be installed by hand.

1. Download the latest `.dmg` from https://github.com/alacritty/alacritty/releases
2. Drag `Alacritty.app` into `/Applications`
3. Clear the quarantine flag so macOS will open it:

`xattr -dr com.apple.quarantine /Applications/Alacritty.app`

4. Re-run the alacritty role to link the config:

`sh ./install.sh --tags alacritty`

## 5. Install languages with asdf

Neovim needs Node for coc.nvim and copilot.vim, so at minimum install `nodejs`.

`asdf plugin add nodejs`

`asdf install nodejs latest`

`asdf set --home nodejs latest`

Repeat for any other languages you need (`ruby`, `python`, `lua`, `terraform`, `terraform-ls`). Each `asdf set --home` writes the version to `~/.tool-versions`.

## To brew bundle / brew cleanup
`brew_bundle`

`brew_cleanup`

## Base Ansible command
`ansible-playbook ansible/main.yml -i ansible/hosts -v -K`
