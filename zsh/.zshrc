#!/usr/bin/env bash
#
echo "this is .zshrc"
#Dodanie klucza SSH do "sesji" woodpecker
ssh-add -K ~/.ssh/id_ed25519

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
export REQUESTS_CA_BUNDLE=/Users/antek/Documents/woodi_things/auth/authority.pem
export PATH="$HOME/bin:/usr/local/bin:$PATH:/Users/antek/Desktop/sh" #Path to scripts and to setup bonfire properly export LC_ALL=en_US.UTF-8
export PATH="$PATH:/usr/local/bin/python3.9"
export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu15.28.51-ca-jdk15.0.1-macosx_x64"
export JDK_HOME="/Library/Java/JavaVirtualMachines/zulu15.28.51-ca-jdk15.0.1-macosx_x64"
# Path to your oh-my-zsh installation.
export TERM="xterm-256color"
export ZSH="/Users/antek/.oh-my-zsh"
export PATH="/usr/local/opt/grep/libexec/gnubin:$PATH"
export ECLIPSE_HOME="/Applications/Eclipse.app/Contents/Eclipse"
#export _JAVA_OPTIONS=-Xmx3072m
export PGPASSFILE="/Users/antek/.pgpass"
export EDITOR='vim'
#export PAGER="vim -R -u ~/.vimrc_psql -"

# Should set proper colors while in tmux and while not
export TERM=xterm-256color
[ -n "$TMUX" ] && export TERM=screen-256color


#turn on trackpad acceleration
#defaults write -g com.apple.trackpad.scaling 1
#turn off mouse acceleration
#defaults write -g com.apple.mouse.scaling -1
#change trackpad scaling to have even more sensitivity!
defaults write -g com.apple.trackpad.scaling -float 13.0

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

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in ~/.oh-my-zsh/plugins/*
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git
	docker)

source $ZSH/oh-my-zsh.sh
source /usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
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
#~/.profile aliases + my global variables
SELENIUM='/Users/antek/project/TestWoodpecker'
WOOD='/Users/antek/project/Woodpecker'
WOOD2='/Users/antek/project/Woodpecker_copy/woodpecker'
UTILS='/Users/antek/project/utilityscripts'
ECLIM='/Applications/Eclipse.app/Contents/Eclipse/eclimd'
BONFIR='/Users/antek/project/utilityscripts/bonfire/'
DOCK='/Users/antek/project/Woodpecker/woodpecker/dev'
VISUALVM='/Users/antek/project/visualvm/visualvm_20/bin'
OFFICE='/Users/antek/project/woodpeckerOffice/office'
OFFICE2='/Users/antek/project/woodpeckerOffice/office2'
IAM='/Users/antek/project/woodpeckerIAM/iam'
SYNCHRONIZER='/Users/antek/project/woodpeckerSynchronizer/OfficeDataSynchronizer'
SYSTEM_MAIL_SENDER='/Users/antek/project/woodpeckerSMS/system-mail-sender'
PIPEDRIVE_SYNCHRONIZER='/Users/antek/project/woodpeckerPipedriveSynchronizer/pipedrivedatasynchronizer'
WPK8S='/Users/antek/project/wpk8s/wp-k8s'
WRA='/Users/antek/project/woodpeckerApiv2/woodpecker-rest-api'
PLM='/Users/antek/project/woodpeckerPLM/promo-links-manager'

alias selenium='cd $SELENIUM'
alias wood='cd $WOOD'
alias wood2='cd $WOOD2'
alias utils='cd $UTILS'
alias eclim='cd $ECLIM'
alias bonfir='cd $BONFIR'
alias dock='cd $DOCK'
alias visualvm='cd $VISUALVM'
alias office='cd $OFFICE'
alias office2='cd $OFFICE2'
alias iam='cd $IAM'
alias synchronizer='cd $SYNCHRONIZER'
alias sms='cd $SYSTEM_MAIL_SENDER'
alias pipedrivedatasynchronizer='cd $PIPEDRIVE_SYNCHRONIZER'
alias wpk8s='cd $WPK8S'
alias wra='cd $WRA'
alias plm='cd $PLM'

alias ccsv='/Users/antek/project/scripts/csv_creator.bash'
alias l='ls -lAFGh'
alias ll='ls -gFGh'
alias bonerr='bonfire --node prod "Severity:ERROR OR _exists_:StackTrace" -e _id -e name'

#database !!!!!!
#TODO check if it can be used in some kind of querry
alias dblocal='docker container exec -it wp-postgres psql -d woodpecker -U maco'
#alias dbref='export PAGER="/usr/bin/less -S"; psql -h db-test1.prod.woodpecker -U antek.antoniow -d woodpecker'
alias dbref='export PAGER="vim -R -u ~/.vimrc_psql -"; psql -h db-test1.prod.woodpecker -U antek.antoniow -d woodpecker'
alias dblocall='docker container exec -it wp-postgres psql -d logger -U maco'
alias dbrefl='export PAGER="/usr/bin/less -S"; psql -h db-test1.prod.woodpecker -U antek.antoniow -d logger'
alias ax='tmuxinator'
alias f=myFind
alias fr=myRealPath
alias fzf='fzf --height=10'
alias j8='export JAVA_HOME="/Library/Java/JavaVirtualMachines/jdk1.8.0_201.jdk/Contents/Home"'
alias j11='export JAVA_HOME="/Library/Java/JavaVirtualMachines/jdk-11.0.9.jdk/Contents/Home"'
alias z8='export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu8.50.0.51-ca-jdk8.0.275-macosx_x64"'
alias z7='export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu7.44.0.11-ca-jdk7.0.292-macosx_x64"'
alias z13='export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu13.35.51-ca-jdk13.0.5.1-macosx_x64"'
alias z15='export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu15.28.51-ca-jdk15.0.1-macosx_x64"'
alias springstart='mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Dspring.profiles.active=dev -Dlog4j.configurationFile=dev/log4j2-dev.xml"'
alias springdebug='mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Dspring.profiles.active=dev -Dlog4j.configurationFile=dev/log4j2-dev.xml -Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=n,address=5005"'



#Kamila rzeczy do sprawdzania czy jest nowa wersja skryptu
UTILS='/Users/antek/project/utilityscripts'

for possiblyDir in $UTILS/_*; do
    if [[ -d "$possiblyDir" && ! -L "$possiblyDir" ]]; then
        source $possiblyDir/*
    fi
done


#must have ! włączanie L's theme
L() {
    afplay ~/project/fun_things/L\'s\ Theme/Death\ Note\ Soundtrack\ -\ L\'s\ Theme.mp3
}

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
# Use ~~ as the trigger sequence instead of the default **
export FZF_COMPLETION_TRIGGER=',,'
