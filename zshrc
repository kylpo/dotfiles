#--------------------------------------------------
# exports
#--------------------------------------------------

# Path to your oh-my-zsh installation.
export ZSH=$HOME/.oh-my-zsh

# https://twitter.com/ariabuckles/status/772209060506587136
export PATH=$HOME/bin:$HOME/opt/bin:$PATH:./node_modules/.bin
export PATH=$PATH:$HOME/.yarn/bin
export PATH=$PATH:$HOME/flutter/bin

export ANDROID_HOME=~/Library/Android/sdk
export PATH=${PATH}:${ANDROID_HOME}/tools
export PATH=${PATH}:${ANDROID_HOME}/platform-tools


# pyenv
#export PATH="/Users/kylpo/.pyenv/bin:$PATH"
#eval "$(pyenv init -)"
#eval "$(pyenv virtualenv-init -)"

# export MYVIMRC='~/.config/nvim/init.vim'
# export EDITOR=nvim
# export NVM_DIR=$HOME/.nvm

# speed up zsh init by lazy-loading nvm
# export NVM_LAZY_LOAD=true

# export MYVIMRC='~/.vim/init.vim'
# export EDITOR=vim
export MYVIMRC='~/.nvim/init.vim'
export EDITOR=nvim
# export FZF_DEFAULT_COMMAND='ag -g ""'   # Setting ag as the default source for fzf
export FZF_DEFAULT_COMMAND='ag --hidden --ignore .git -g ""'   # Setting ag as the default source for fzf

# history size
export HISTFILESIZE=10000
export HISTSIZE=10000

#--------------------------------------------------
# oh-my-zsh
#--------------------------------------------------

# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
ZSH_THEME="hyperzsh"

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# plugins=(git brew)
# plugins=(tmux)

# plugins+=(zsh-nvm)
plugins+=(zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh


#--------------------------------------------------
# sourcing
#--------------------------------------------------
# . `brew --prefix`/etc/profile.d/z.sh
# [ -f ~/.z.sh ] && source ~/.z.sh
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

source /opt/homebrew/etc/profile.d/z.sh

#--------------------------------------------------
# commands
#--------------------------------------------------

alias l='ls -l'
alias la='ls -A'
alias ll='ls -alF'alias llh='ls -alh'
alias lls='ls -lSr' #sort by size
alias llsh='ls -lSrh' #sort by size
alias latr='ls -latr'

alias 400='chmod 400'
alias 600='chmod 600'
alias 644='chmod 644'
alias 700='chmod 700'
alias 755='chmod 755'
alias 777='chmod 777'

alias gs='git status'
alias gd='git diff'
alias gbd='BRANCH=$(git rev-parse --abbrev-ref HEAD) && git checkout dev && git branch -d $BRANCH && git pull'
alias gpu='git push'
alias gpl='git pull'
alias gco='git checkout'
alias gco-='git checkout -'
alias clone='hub clone'
alias fix="git diff --name-only | uniq | xargs vim"

alias precommit='"$(git rev-parse --git-dir)/hooks/pre-commit"'

# alias start='yarn start'
# alias run='yarn run'
# alias build='yarn run build'
# alias clean='yarn run clean'
# alias upgrade='yarn upgrade-interactive'

alias desktop="cd ~/Desktop"

alias up='cd ..'
alias up2='cd ../..'
alias up3='cd ../../..'
alias up4='cd ../../../..'
alias up5='cd ../../../../..'

alias weather="curl -4 wttr.in"
alias pomo="pomojs --log ~/.pomo.log --tmux"

# alias rm=trash
# idea from https://github.com/andreafrancia/trash-cli#can-i-alias-rm-to-trash-put
alias rm='echo "NOPE!!! $(tput bold)Use $(tput setaf 2)trash$(tput sgr0). $(tput dim)(or \\\rm to override this)"; false'

alias t=tmux

# convenience aliases for editing configs
alias ev='vim ~/.vimrc'
alias et='vim ~/.tmux.conf'
alias ez='vim ~/.zshrc'

# http://developer.telerik.com/topics/mobile-development/launch-android-emulators-ios-simulators-command-line/
alias android-avd="emulator -avd Nexus_5X_API_24 &"
alias ios-simulator="open /Applications/Xcode.app/Contents/Developer/Applications/Simulator.app/"

# custom binary shorthands
alias td='thunderdome'

# Claude Code's "Bash" tool executes commands in $SHELL, which we've auto-set to zsh.
# zsh doesn't word-split unquoted $vars, so bash-style scripts (e.g. `for f in
# $FILES`) silently misbehave. Force the tool to use bash by overriding $SHELL
# for the claude process only. Point at Homebrew's bash (5.x) instead of Apple's
# /bin/bash (frozen at 3.2.57, no associative arrays, ${var,,}, mapfile, etc.).
alias claude='SHELL="$(brew --prefix)/bin/bash" claude'

alias c='claude'
alias ch='claude --effort high'
alias cx='claude --effort xhigh'
alias cm='claude --effort max'

alias f='claude --model fable'
alias fh='claude --model fable --effort high'
alias fx='claude --model fable --effort xhigh'
alias fm='claude --model fable --effort max'

# cross-platform clipboard copy (reads from stdin)
copy() {
  if [[ "$OSTYPE" == "darwin"* ]]; then
    pbcopy
  elif [[ -n "$WAYLAND_DISPLAY" ]] && command -v wl-copy >/dev/null 2>&1; then
    wl-copy
  elif command -v xclip >/dev/null 2>&1; then
    xclip -selection clipboard
  elif command -v xsel >/dev/null 2>&1; then
    xsel --clipboard --input
  elif [[ "$OSTYPE" == "cygwin" || "$OSTYPE" == "msys" ]]; then
    clip
  else
    echo "copy: no clipboard utility found" >&2
    return 1
  fi
}

# pwd: print the working directory as usual, and also copy it to the clipboard
# (without a trailing newline). `builtin pwd` avoids recursing into this function.
pwd() {
  local dir
  dir="$(builtin pwd "$@")" || return
  print -r -- "$dir"
  printf '%s' "$dir" | copy
}

# Make CTRL-Z background things and unbackground them.
# from wincent https://github.com/wincent/wincent/commit/30b502d811fbf4ca058db3a6f006aaecab68f6b7
# function fg-bg() {
#   if [[ $#BUFFER -eq 0 ]]; then
#     fg
#   else
#     zle push-input
#   fi
# }
# zle -N fg-bg
# bindkey '^Z' fg-bg

# from https://gist.github.com/tj/80a787364d97b391317d7aed35ad390b
show_icons () {
  defaults write com.apple.finder CreateDesktop true
  killall Finder
}

hide_icons () {
  defaults write com.apple.finder CreateDesktop false
  killall Finder
}

cd () {
  builtin cd $@ && ls -aG
}

# open vim
v () {
  if [ $# -eq 0 ]
  then
    # open current directory
    # vim .
    [[ "$OSTYPE" == "darwin"* ]] && reattach-to-user-namespace -l nvim . || nvim .
  else
    # open argument
    # vim $1
    [[ "$OSTYPE" == "darwin"* ]] && reattach-to-user-namespace -l nvim $1 || nvim $1
  fi
}

# from https://github.com/scottrbaxter/profile/blob/master/scripts/macos-bundle-identifier
# related: https://gist.github.com/scottrbaxter/8a150546cd4a306cbd8adcf3ce52fe8b 
bundleIdentifier(){
    echo -e "$(mdls -name kMDItemCFBundleIdentifier -raw "$1")"
}

# Anonymous function to avoid leaking NBSP variable.
# see https://www.youtube.com/watch?v=uglorjY0Ntg
function () {
  if [[ -n "$TMUX" ]]; then
    # Note use a non-breaking space at the end of the prompt because we can use it as
    # a find pattern to jump back in tmux.
    local NBSP=' '
    export PS1="$PS1$NBSP"
    export ZLE_RPROMPT_INDENT=0
  fi
}

# # Colors taken from @wincent
# ##
#
# BASE16_CONFIG=~/.vim/.base16
#
# # Takes a hex color in the form of "RRGGBB" and outputs its luma (0-255, where
# # 0 is black and 255 is white).
# #
# # Based on: https://github.com/lencioni/dotfiles/blob/b1632a04/.shells/colors
# luma() {
#   local COLOR_HEX=$1
#
#   if [ -z "$COLOR_HEX" ]; then
#     echo "Missing argument hex color (RRGGBB)"
#     return 1
#   fi
#
#   # Extract hex channels from background color (RRGGBB).
#   local COLOR_HEX_RED=$(echo "$COLOR_HEX" | cut -c 1-2)
#   local COLOR_HEX_GREEN=$(echo "$COLOR_HEX" | cut -c 3-4)
#   local COLOR_HEX_BLUE=$(echo "$COLOR_HEX" | cut -c 5-6)
#
#   # Convert hex colors to decimal.
#   local COLOR_DEC_RED=$((16#$COLOR_HEX_RED))
#   local COLOR_DEC_GREEN=$((16#$COLOR_HEX_GREEN))
#   local COLOR_DEC_BLUE=$((16#$COLOR_HEX_BLUE))
#
#   # Calculate perceived brightness of background per ITU-R BT.709
#   # https://en.wikipedia.org/wiki/Rec._709#Luma_coefficients
#   # http://stackoverflow.com/a/12043228/18986
#   local COLOR_LUMA_RED=$((0.2126 * $COLOR_DEC_RED))
#   local COLOR_LUMA_GREEN=$((0.7152 * $COLOR_DEC_GREEN))
#   local COLOR_LUMA_BLUE=$((0.0722 * $COLOR_DEC_BLUE))
#
#   local COLOR_LUMA=$(($COLOR_LUMA_RED + $COLOR_LUMA_GREEN + $COLOR_LUMA_BLUE))
#
#   echo "$COLOR_LUMA"
# }
#
# color() {
#   local SCHEME="$1"
#   local BASE16_DIR=~/.zsh/base16-shell/scripts
#
#   if [ $# -eq 0 ]; then
#     if [ -s "$BASE16_CONFIG" ]; then
#       cat ~/.vim/.base16
#       return
#     else
#       SCHEME=help
#     fi
#   fi
#
#   case "$SCHEME" in
#   help)
#     echo 'color [tomorrow-night|ocean|grayscale-light|...]'
#     echo
#     echo 'Available schemes:'
#     color ls
#     ;;
#   ls)
#     find "$BASE16_DIR" -name 'base16-*.sh' | \
#       sed -E 's|.+/base16-||' | \
#       sed -E 's/\.sh//' | \
#       column
#       ;;
#   *)
#     FILE="$BASE16_DIR/base16-$SCHEME.sh"
#     if [[ -e "$FILE" ]]; then
#       local BG=$(grep color_background= "$FILE" | cut -d \" -f2 | sed -e 's#/##g')
#       local LUMA=$(luma "$BG")
#       local LIGHT=$((LUMA > 127.5))
#       local BACKGROUND=dark
#       if [ "$LIGHT" -eq 1 ]; then
#         BACKGROUND=light
#       fi
#
#       echo "$SCHEME" >! "$BASE16_CONFIG"
#       echo "$BACKGROUND" >> "$BASE16_CONFIG"
#       sh "$FILE"
#
#       if [ -n "$TMUX" ]; then
#         local CC=$(grep color18= "$FILE" | cut -d \" -f2 | sed -e 's#/##g')
#         if [ -n "$BG" -a -n "$CC" ]; then
#           echo "$BG"
#           echo "$CC"
#           command tmux set -a window-active-style "bg=#$BG"
#           command tmux set -a window-style "bg=#$CC"
#           command tmux set -g pane-active-border-bg "#$CC"
#           command tmux set -g pane-border-bg "#$CC"
#         fi
#       fi
#     else
#       echo "Scheme '$SCHEME' not found in $BASE16_DIR"
#       return 1
#     fi
#     ;;
#   esac
#
# }
#
# function () {
#   if [[ -s "$BASE16_CONFIG" ]]; then
#     local SCHEME=$(head -1 "$BASE16_CONFIG")
#     local BACKGROUND=$(sed -n -e '2 p' "$BASE16_CONFIG")
#     if [ "$BACKGROUND" != 'dark' -a "$BACKGROUND" != 'light' ]; then
#       echo "warning: unknown background type in $BASE16_CONFIG"
#     fi
#     color "$SCHEME"
#   else
#     # Default.
#     color tomorrow-night
#   fi
# }


# function ranger-cd {
#   tempfile='/tmp/chosendir'
#   ranger --choosedir="$tempfile" "${@:-$(pwd)}"
#   test -f "$tempfile" &&
#   if [ "$(cat -- "$tempfile")" != "$(echo -n `pwd`)" ]; then
#     cd -- "$(cat "$tempfile")"
#   fi
#   rm -f -- "$tempfile"
# }

# This binds Ctrl-O to ranger-cd:
# bind '"\C-o":"ranger-cd\C-m"'

# OPAM configuration
# . /Users/kylepoole/.opam/opam-init/init.zsh > /dev/null 2> /dev/null || true
# eval $(opam config env)


export N_PREFIX="$HOME/n"; [[ :$PATH: == *":$N_PREFIX/bin:"* ]] || PATH+=":$N_PREFIX/bin"  # Added by n-install (see http://git.io/n-install-repo).

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export PATH="/usr/local/opt/arm-gcc-bin@8/bin:$PATH"
export PATH="/usr/local/opt/avr-gcc@8/bin:$PATH"
export PATH="/usr/local/opt/sqlite/bin:$PATH"
export PATH="/usr/local/opt/icu4c/bin:$PATH"
export PATH="/usr/local/opt/icu4c/sbin:$PATH"
export PATH="/usr/local/opt/ncurses/bin:$PATH"
export QMK_HOME=$HOME/qmk_firmware
export PATH="/usr/local/sbin:$PATH"

# Local overrides and additions
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"


# automatically choose which Homebrew installation to use depending whether it is running on Rosetta
# from https://indiespark.top/software/run-command-line-apple-silicon/
if [ "$(sysctl -n sysctl.proc_translated)" = "1" ]; then
  eval "$(/usr/local/bin/brew shellenv)"
else
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
. "$HOME/.local/bin/env"

# Added by Antigravity
export PATH="/Users/kylpo/.antigravity/antigravity/bin:$PATH"

# >>> the-way >>>
export THE_WAY_DOCS="/Users/kylpo/github/the-way/docs"
# <<< the-way <<<
