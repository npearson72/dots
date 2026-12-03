# frozen_string_literal: true

work = File.read("#{Dir.home}/.dots/.env").match?(/COMPUTER_USE=(work)/)
home = File.read("#{Dir.home}/.dots/.env").match?(/COMPUTER_USE=(home)/)

brew 'ansible'
brew 'antidote'
brew 'git'
brew 'asdf'
brew 'autojump'
brew 'awscli'
brew 'bat'
brew 'blueutil' if work
brew 'cloudflared'
brew 'cmake'
brew 'coreutils'
brew 'diff-so-fancy'
brew 'dockutil'
brew 'doctl'
brew 'fd'
brew 'findutils'
brew 'flyctl'
brew 'fzf'
brew 'gawk'
brew 'gcc'
brew 'ghostscript' if work
brew 'git-crypt'
brew 'gnu-sed'
brew 'gnu-tar'
brew 'gnu-which'
brew 'gnupg'
brew 'gzip'
brew 'htop'
brew 'imagemagick'
brew 'kubelogin' if work
brew 'mas'
brew 'neovim'
brew 'openssh'
brew 'pet'
brew 'postgresql@17', restart_service: :changed
brew 'redis', restart_service: :changed
brew 'ripgrep'
brew 'tmux'
brew 'tmuxp'
brew 'tree'
brew 'unzip'
brew 'wget'
brew 'zsh'
cask '1password'
cask '1password-cli'
cask 'android-commandlinetools' if work
cask 'claude-code@latest'
cask 'cloudflare-warp' if home
cask 'docker-desktop'
cask 'dropbox' if home
cask 'figma'
cask 'font-hack-nerd-font'
cask 'google-chrome', args: { appdir: '/Applications' }
cask 'gpg-suite' if work
cask 'hammerspoon'
cask 'iina'
cask 'notunes'
cask 'pgadmin4'
cask 'postman'
cask 'rectangle'
cask 'slack' if work
cask 'tailscale-app' if home
cask 'temurin' if work # Java JDK
cask 'transmission' if home
mas 'Bear', id: '1091189122'.to_i
mas 'Xcode', id: '497799835'.to_i
