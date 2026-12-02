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

## To brew bundle / brew cleanup
`brew_bundle`

`brew_cleanup`

## Base Ansible command
`ansible-playbook main.yml -i inventory -v -K`
