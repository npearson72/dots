#!/bin/sh
set -o nounset -o pipefail -o errexit

HOMEBREW_BIN=/opt/homebrew/bin/brew

installHomeBrew() {
  if [ -x "$HOMEBREW_BIN" ]; then
    echo "\n=> Homebrew already installed\n"
    return
  fi

  echo "\n=> Installing Homebrew\n"

  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
}

addHomeBrewToPath() {
  eval "$($HOMEBREW_BIN shellenv)"
}

installAnsible() {
  if command -v ansible > /dev/null; then
    echo "\n=> Ansible already installed\n"
    return
  fi

  echo "\n=> Installing Ansible\n"

  brew install ansible
}

buildAnsible() {
  echo "\n=> Building Ansible Playbooks\n"

  ansible-playbook ansible/main.yml -i ansible/hosts -v -K "$@"
}


# Run...

cd "$(dirname "$0")" # Run script from script root no matter where it's called

if [ ! -f .env ]; then
  echo "\n=> Missing '$(pwd)/.env'. Make one first! Goodbye."
  exit 1
fi

# Load all variables from .env and export them all for Ansible to read
set -o allexport
source .env
set +o allexport

installHomeBrew
addHomeBrewToPath
installAnsible
buildAnsible "$@"

echo "\n=> Finished!\n"
