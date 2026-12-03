#!/bin/bash

[ ! -f ~/.oh-my-zsh/README.md ] && echo "Installing oh my zsh" &&
    mkdir $HOME/temp_omz &&
	git clone --quiet --depth 1 https://github.com/ohmyzsh/ohmyzsh.git $HOME/temp_omz &&
    cp -r $HOME/temp_omz/* $HOME/.oh-my-zsh/ &&
    rm -rf $HOME/temp_omz

[ ! -d ~/.fzf ] && echo "Installing junegunn fzf integration" &&
	git clone --quiet --depth 1 https://github.com/junegunn/fzf.git ~/.fzf

[ ! -d ~/.fzf/fzftab ] && echo "Installing fzf tab" &&
	git clone --quiet --depth 1 https://github.com/Aloxaf/fzf-tab ~/.fzf/fzftab

DIR=~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
[ ! -d $DIR ] && echo "Installing zsh autosuggestions" &&
	git clone --quiet --depth 1 https://github.com/zsh-users/zsh-autosuggestions "${DIR}"

DIR=~/.oh-my-zsh/custom/plugins/fast-syntax-highlighting
[ ! -d $DIR ] && echo "Installing fast syntax highlighting" &&
	git clone --quiet --depth 1 https://github.com/zdharma-continuum/fast-syntax-highlighting.git "${DIR}"

export EDITOR=nvim

export GOPATH=$HOME/go
export GOBIN=$GOPATH/bin
export PATH=$HOME/.cargo/bin:$HOME/.local/bin:$GOBIN:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# shellcheck disable=SC2034
# p>GggG
ZSH_THEME="afowlerjulian"

# Allow hex colors (prompt, highlighting) even without truecolor support
# (nearcolor always approximates to 256 colors, so only load it when needed)
[[ $COLORTERM == (truecolor|24bit) ]] || zmodload zsh/nearcolor

# shellcheck disable=SC2034
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#6e6763"

# fzf-tab
autoload -U compinit; compinit
source ~/.fzf/fzftab/fzf-tab.plugin.zsh

# zsh-syntax-highlighting causes slow start
# shellcheck disable=SC2034
plugins=(colored-man-pages zsh-autosuggestions fast-syntax-highlighting tmux git zoxide eza fzf)
# shellcheck disable=SC1091

# Automatically update without prompt
DISABLE_UPDATE_PROMPT=true
source "$ZSH"/oh-my-zsh.sh

# Syntax highlighting: zenbones (dark), low contrast, no bold
FAST_HIGHLIGHT_STYLES[default]="none"
FAST_HIGHLIGHT_STYLES[unknown-token]="fg=#de6e7c"
FAST_HIGHLIGHT_STYLES[commandseparator]="fg=#868c91"
FAST_HIGHLIGHT_STYLES[redirection]="fg=#868c91"
FAST_HIGHLIGHT_STYLES[comment]="fg=#6e6763"
FAST_HIGHLIGHT_STYLES[reserved-word]="fg=#a1938c"
FAST_HIGHLIGHT_STYLES[subcommand]="fg=#a1938c"
FAST_HIGHLIGHT_STYLES[alias]="fg=#b4bdc3"
FAST_HIGHLIGHT_STYLES[suffix-alias]="fg=#b4bdc3"
FAST_HIGHLIGHT_STYLES[builtin]="fg=#b4bdc3"
FAST_HIGHLIGHT_STYLES[function]="fg=#b4bdc3"
FAST_HIGHLIGHT_STYLES[command]="fg=#b4bdc3"
FAST_HIGHLIGHT_STYLES[precommand]="fg=#b4bdc3"
FAST_HIGHLIGHT_STYLES[hashed-command]="fg=#b4bdc3"
FAST_HIGHLIGHT_STYLES[single-sq-bracket]="fg=#b4bdc3"
FAST_HIGHLIGHT_STYLES[double-sq-bracket]="fg=#b4bdc3"
FAST_HIGHLIGHT_STYLES[double-paren]="fg=#a1938c"
FAST_HIGHLIGHT_STYLES[path]="fg=#979fa4"
FAST_HIGHLIGHT_STYLES[path-to-dir]="fg=#979fa4,underline"
FAST_HIGHLIGHT_STYLES[globbing]="fg=#a1938c"
FAST_HIGHLIGHT_STYLES[globbing-ext]="fg=#a1938c"
FAST_HIGHLIGHT_STYLES[history-expansion]="fg=#a1938c"
FAST_HIGHLIGHT_STYLES[paired-bracket]="bg=#3d4042"
FAST_HIGHLIGHT_STYLES[bracket-level-1]="fg=#979fa4"
FAST_HIGHLIGHT_STYLES[bracket-level-2]="fg=#868c91"
FAST_HIGHLIGHT_STYLES[bracket-level-3]="fg=#6e6763"
FAST_HIGHLIGHT_STYLES[single-hyphen-option]="fg=#8d9499"
FAST_HIGHLIGHT_STYLES[double-hyphen-option]="fg=#8d9499"
FAST_HIGHLIGHT_STYLES[back-quoted-argument]="none"
FAST_HIGHLIGHT_STYLES[single-quoted-argument]="fg=#868c91"
FAST_HIGHLIGHT_STYLES[double-quoted-argument]="fg=#868c91"
FAST_HIGHLIGHT_STYLES[dollar-quoted-argument]="fg=#868c91"
FAST_HIGHLIGHT_STYLES[back-dollar-quoted-argument]="fg=#8d9499"
FAST_HIGHLIGHT_STYLES[back-or-dollar-double-quoted-argument]="fg=#8d9499"
FAST_HIGHLIGHT_STYLES[variable]="fg=#979fa4"
FAST_HIGHLIGHT_STYLES[assign]="none"
FAST_HIGHLIGHT_STYLES[assign-array-bracket]="fg=#979fa4"
FAST_HIGHLIGHT_STYLES[mathvar]="fg=#979fa4"
FAST_HIGHLIGHT_STYLES[mathnum]="fg=#868c91"
FAST_HIGHLIGHT_STYLES[matherr]="fg=#de6e7c"
FAST_HIGHLIGHT_STYLES[here-string-tri]="fg=#a1938c"
FAST_HIGHLIGHT_STYLES[here-string-text]="none"
FAST_HIGHLIGHT_STYLES[here-string-var]="fg=#8d9499"
FAST_HIGHLIGHT_STYLES[exec-descriptor]="fg=#a1938c"
FAST_HIGHLIGHT_STYLES[fornum]="fg=#868c91"
FAST_HIGHLIGHT_STYLES[foroper]="fg=#a1938c"
FAST_HIGHLIGHT_STYLES[forsep]="fg=#a1938c"
FAST_HIGHLIGHT_STYLES[case-input]="fg=#b4bdc3"
FAST_HIGHLIGHT_STYLES[case-parentheses]="fg=#a1938c"
FAST_HIGHLIGHT_STYLES[case-condition]="bg=#3d4042"


# Setup VI mode
bindkey -v

# Different Cursors in different modes
export KEYTIMEOUT=1
function zle-keymap-select {
if [[ ${KEYMAP} == vicmd ]] ||
[[ $1 = 'block' ]]; then
echo -ne '\e[1 q'
elif [[ ${KEYMAP} == main ]] ||
[[ ${KEYMAP} == viins ]] ||
[[ ${KEYMAP} = '' ]] ||
[[ $1 = 'beam' ]]; then
echo -ne '\e[5 q'
fi
}
zle -N zle-keymap-select
zle-line-init() {
zle -K viins
echo -ne "\e[5 q"
}
zle -N zle-line-init
echo -ne '\e[5 q'
preexec() { echo -ne '\e[5 q' ;}

# Setup OSC52 yank
yank-osc52-buf() {
echo "$BUFFER" | ${COPY_CMD} >/dev/null 2>&1
printf "\033]52;c;%s\a" "$(printf %s "$BUFFER" | head -c 8388608 | base64 -w 0)"
}

yank-osc52-cutbuf() {
echo "$CUTBUFFER" | ${COPY_CMD} >/dev/null 2>&1
printf "\033]52;c;%s\a" "$(printf %s "$CUTBUFFER" | head -c 8388608 | base64 -w 0)"
}

zle -N yank-osc52-buf
bindkey -M vicmd 'y' yank-osc52-buf

vi-yank-osc52() { zle vi-yank; yank-osc52-cutbuf; }
zle -N vi-yank-osc52
bindkey -M visual 'y' vi-yank-osc52


# User configuration
alias v="nvim"
alias vi="nvim"
alias l="ls -al"
alias lg="lazygit"

#alias ls="eza"

alias s="ssh"

# This fixes SSH agent forwarding togehter with
# $HOME/.ssh/config
STABLE_SSH_AUTH_SOCK="$HOME/.ssh/ssh_auth_sock"
if [ ! -S "${STABLE_SSH_AUTH_SOCK}" ] && [ -S "${SSH_AUTH_SOCK-}" ]; then
  ln -sf -- "$SSH_AUTH_SOCK" "${STABLE_SSH_AUTH_SOCK}"
fi

# shellcheck disable=SC1090
FILE=~/.zshrc_system_specific
if [ -f "$FILE" ]; then
  source "$FILE"
fi
