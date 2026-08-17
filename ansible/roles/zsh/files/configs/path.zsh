# Path
PATH='/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'

LOCAL_BIN="$HOME/.local/bin"
ASDF_SHIMS_PATH="$HOME/.asdf/shims"

GNU_PATH="$HOMEBREW_PREFIX_DIR/opt/coreutils/libexec/gnubin:\
$HOMEBREW_PREFIX_DIR/opt/findutils/libexec/gnubin:\
$HOMEBREW_PREFIX_DIR/opt/gnu-tar/libexec/gnubin:\
$HOMEBREW_PREFIX_DIR/opt/gnu-which/libexec/gnubin"

export ANDROID_HOME="$HOME/Library/Android/sdk"

EXTRAS_PATH="$HOMEBREW_PREFIX_DIR/bin/aws_completer:\
$HOMEBREW_PREFIX_DIR/opt/postgresql@17/bin:\
$HOMEBREW_PREFIX_DIR/opt/openssl/bin:\
$ANDROID_HOME/cmdline-tools/latest/bin:\
$ANDROID_HOME/platform-tools:\
$ANDROID_HOME/emulator"

export PATH="$LOCAL_BIN:$ASDF_SHIMS_PATH:$GNU_PATH:$EXTRAS_PATH:$PATH"

# Manpath
GNU_MANPATH="$HOMEBREW_PREFIX_DIR/opt/coreutils/libexec/gnuman:\
$HOMEBREW_PREFIX_DIR/opt/gnu-sed/libexec/gnuman:\
$HOMEBREW_PREFIX_DIR/opt/gnu-tar/libexec/gnuman:\
$HOMEBREW_PREFIX_DIR/opt/gnu-which/libexec/gnuman"

export MANPATH="$GNU_MANPATH:$MANPATH"
