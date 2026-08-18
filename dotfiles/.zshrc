# shellcheck disable=SC2148,SC1091

# https://consoledonottrack.com/
export DO_NOT_TRACK=1

# Add timestamp display to `history` command
export HIST_STAMPS="dd.mm.yyyy"

# Set VSCode as the default editor
export EDITOR="code"

# Change lsd "overly permissive permissions" indicator to be more readable
export LS_COLORS="$LS_COLORS:ow=30;101:"

# Set vars for React Native development
export JAVA_HOME=/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home
export ANDROID_HOME=$HOME/Library/Android/sdk

# Extend PATH
# 1. Add GNU versions of core utilities to start of PATH to override defaults
# 2. Add X11 (XQuartz) to end of PATH
# 3. Add Android SDK paths to end of PATH
# NOTE: Overriding core utils with GNU equivalents causes 'brew doctor' warnings
export PATH="$HOMEBREW_PREFIX/opt/coreutils/libexec/gnubin:$PATH"
export PATH="$HOMEBREW_PREFIX/opt/findutils/libexec/gnubin:$PATH"
export PATH="$HOMEBREW_PREFIX/opt/gnu-sed/libexec/gnubin:$PATH"
export PATH="$HOMEBREW_PREFIX/opt/gnu-tar/libexec/gnubin:$PATH"
export PATH="$HOMEBREW_PREFIX/opt/grep/libexec/gnubin:$PATH"
export PATH="$PATH:/opt/X11/bin"
export PATH="$PATH:$ANDROID_HOME/emulator"
export PATH="$PATH:$ANDROID_HOME/platform-tools"

# source $HOMEBREW_PREFIX/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh
source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
source "$HOMEBREW_PREFIX/opt/fzf-tab/share/fzf-tab/fzf-tab.zsh"

# Load Antidote and plugins
source "$HOMEBREW_PREFIX/opt/antidote/share/antidote/antidote.zsh"
antidote load

# Source additional files last to override any plugins
[[ -f $HOME/.aliases ]] && source "$HOME/.aliases"
[[ -f $HOME/.extra ]] && source "$HOME/.extra"


# shellcheck disable=SC1090
for file in "$HOME/bin/"*.zsh; do
  [ -f "$file" ] && source "$file"
done

# enable git autocompletion
autoload -Uz compinit && compinit

eval "$(starship init zsh)"

# shellcheck disable=SC1090
[[ "$TERM_PROGRAM" == "kiro" ]] && . "$(kiro --locate-shell-integration-path zsh)"

export CODEX_HOME="$HOME/.codex"
# Work environment switcher
[[ -f $HOME/.work.zsh ]] && source "$HOME/.work.zsh"


export EDITOR="code"
export VISUAL="code -w"

export PATH="$HOME/.bun/bin:$PATH"