#!/usr/bin/env bash
#
echo "this is .zshrc"
#Dodanie klucza SSH do "sesji" woodpecker
#ssh-add -k ~/.ssh/id_ed25519

#alias sshwood='ssh-add -k ~/.ssh/id_ed25519'
#alias sshgit='ssh-add -k ~/.ssh/my_git/my_priv_git'

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

GITSTATUS_LOG_LEVEL=DEBUG

#Commands also provided by macOS and the commands dir, dircolors, vdir have been installed with the prefix "g".
#If you need to use these commands with their normal names, you can add a "gnubin" directory to your PATH with:
#  PATH="/usr/local/opt/coreutils/libexec/gnubin:$PATH"

export PATH="$HOME/bin:/opt/homebrew/bin:$PATH:/Users/antek/project/sh_files" #Path to scripts and to setup bonfire properly export LC_ALL=en_US.UTF-8
# Add Visual Studio Code (code)
export PATH="/Applications/Visual Studio Code.app/Contents/Resources/app/bin:$PATH"
export PATH="/Library/Frameworks/Python.framework/Versions/3.9/bin:$PATH"
export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:$PATH"
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
export PATH="/Users/antek/go/bin:$PATH"
export REQUESTS_CA_BUNDLE="/Users/antek/Documents/wood_thing/authority.pem"

export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu17.40.19-ca-jdk17.0.6-macosx_aarch64"
export JDK_HOME="/Library/Java/JavaVirtualMachines/zulu17.40.19-ca-jdk17.0.6-macosx_aarch64"
export PATH=$JAVA_HOME/bin:$PATH

# Path to your oh-my-zsh installation.
#export TERM="xterm-256color"
export ZSH="/Users/antek/.oh-my-zsh"
export PATH="/opt/homebrew/opt/grep/libexec/gnubin:$PATH"
export ECLIPSE_HOME="/Applications/Eclipse.app/Contents/Eclipse"
#export _JAVA_OPTIONS=-Xmx3072m
export PGPASSFILE="/Users/antek/.pgpass"
export EDITOR='nvim'
# export PAGER="vim -u ~/.vimrc_psql -"
# export PAGER="vim -R -c 'set foldmethod=syntax' --clean - "
export LESS="-XFR"

# Should set proper colors while in tmux and while not
#export TERM="xterm-256color"
#[ -n "$TMUX" ] && export TERM="screen-256color"

#turn on trackpad acceleration
#defaults write -g com.apple.trackpad.scaling 1
#turn off mouse acceleration
#defaults write -g com.apple.mouse.scaling -1
#change trackpad scaling to have even more sensitivity!
#defaults write -g com.apple.trackpad.scaling -float 15.0
#change keyboard repeat rate
defaults write -g KeyRepeat -int 1 # normal minimum is 2 (30 ms)


#set sublimetext as default text editor
defaults write com.apple.LaunchServices/com.apple.launchservices.secure \
    LSHandlers -array-add \
    '{LSHandlerContentType=public.plain-text;LSHandlerRoleAll=com.sublimetext.3;}'


# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
#ZSH_THEME="powerlevel9k/powerlevel9k"
ZSH_THEME="powerlevel10k/powerlevel10k"
#custom/themes/powerlevel9k
#
# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in ~/.oh-my-zsh/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to automatically update without prompting.
# DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS=true

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

#HISTORY
export HISTFILE=~/.zsh_history
export HISTFILESIZE=1000000000
export HISTSIZE=1000000000
export HISTTIMEFORMAT="[%F %T] "

setopt HIST_FIND_NO_DUPS
setopt INC_APPEND_HISTORY

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in ~/.oh-my-zsh/plugins/*
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
    zsh-autosuggestions
    docker
)

source $ZSH/oh-my-zsh.sh
# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
#

#################################################################################
if [ -f ~/.aliasesrc ]; then
    . ~/.aliasesrc
fi


#Kamila rzeczy do sprawdzania czy jest nowa wersja skryptu
UTILS='/Users/antek/project/utilityscripts'

for possiblyDir in "$UTILS"/_*; do
    if [[ -d "$possiblyDir" && ! -L "$possiblyDir" ]]; then
        source "$possiblyDir"/*
    fi
done

# Java LSP settings
export JAR="/usr/local/share/eclipse-jdt-lsp/plugins/org.eclipse.jdt.launching.macosx_3.4.600.v20210323-0524.jar"
export JDTLS_CONFIG="/usr/local/share/eclipse-jdt-lsp/config_mac/config.ini"
#export GRADLE_HOME=$HOME/gradle
#export WORKSPACE=$HOME/workspace


#must have ! włączanie L's theme
L() {
    afplay -q 1 ~/Documents/books/funThingsy/L\'s\ Theme/Death\ Note\ Soundtrack\ -\ L\'s\ Theme.mp3
}



# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
# Use ~~ as the trigger sequence instead of the default **
export FZF_COMPLETION_TRIGGER=',,'

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"
