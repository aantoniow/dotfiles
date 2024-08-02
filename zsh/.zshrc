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
export TERM="xterm-256color"
export ZSH="/Users/antek/.oh-my-zsh"
export PATH="/opt/homebrew/opt/grep/libexec/gnubin:$PATH"
export ECLIPSE_HOME="/Applications/Eclipse.app/Contents/Eclipse"
#export _JAVA_OPTIONS=-Xmx3072m
export PGPASSFILE="/Users/antek/.pgpass"
export EDITOR='nvim'
#export PAGER="vim -R -u ~/.vimrc_psql -"

# Should set proper colors while in tmux and while not
export TERM=xterm-256color
[ -n "$TMUX" ] && export TERM=screen-256color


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
#~/.profile aliases + my global variables
WOOD='/Users/antek/project/woodpecker'
UTILS='/Users/antek/project/utilityscripts'
BONFIR='/Users/antek/project/utilityscripts/bonfire/'
DOCK='/Users/antek/project/woodpecker/woodpecker/dev'
OMNI='/Users/antek/project/woodpecker/woodpecker/dev/omni-compose'
DOCK2='/Users/antek/project/office/dev/docker'
OFFICE='/Users/antek/project/office'
IAM='/Users/antek/project/iam'
ODS='/Users/antek/project/OfficeDataSynchronizer'
SMS='/Users/antek/project/system-mail-sender'
PDS='/Users/antek/project/pipedrivedatasynchronizer'
WPK8S='/Users/antek/project/wp-k8s'
WRA='/Users/antek/project/woodpecker-rest-api'
PLM='/Users/antek/project/promo-links-manager'
DOTFILES='/Users/antek/dotfiles'
MPM='/Users/antek/project/mail-proxy-manager'
WUW='/Users/antek/project/warm-up/warm-up-worker'
WUC='/Users/antek/project/warm-up/warm-up-core'
WFS='/users/antek/project/woodpeckerforsales'
SCM='/Users/antek/project/system-config-manager'
UCM='/Users/antek/project/user-config-manager/'

alias wood='cd $WOOD'
alias utils='cd $UTILS'
alias bonfir='cd $BONFIR'
alias dock='cd $DOCK'
alias omni='cd $OMNI'
alias dock2='cd $DOCK2'
alias office='cd $OFFICE'
alias iam='cd $IAM'
alias scm='cd $SCM'
alias ucm='cd $UCM'
alias ods='cd $ODS'
alias sms='cd $SMS'
alias pds='cd $PDS'
alias wpk8s='cd $WPK8S'
alias wra='cd $WRA'
alias plm='cd $PLM'
alias dotfil='cd $DOTFILES'
alias mpm='cd $MPM'
alias wuc='cd $WUC'
alias wuw='cd $WUW'
alias wfs='cd $WFS'
alias sqlwarmup='cd ~/project/sh_files/warmup/ && vim warmup_check.sql'
alias checkCore='bonfire -@ '\''1 day ago'\'' '\''facility:(warm-up-core) AND (level:1 OR level:2 OR level:3 OR level:4 OR level:5)'\'' --node prod -n 10000'
alias checkWorker='bonfire -@ '\''1 day ago'\'' '\''facility:(warm-up-worker) AND (level:1 OR level:2 OR level:3 OR level:4 OR level:5)'\'' --node prod -n 10000'

alias ccsv='/Users/antek/project/scripts/csv_creator.bash'
alias l='ls -lAFGh --color=auto'
alias ll='ls -gFGh --color=auto'
alias lg='ls -lAFGh | grep -v $1'

# bonfire aliases
alias bonerr='bonfire --node prod "Severity:(ERROR OR FATAL) OR _exists_:StackTrace" -e _id -e name'
alias b.refall="bonfire --node ref"
alias b.prod="bonfire --node prod"
alias b.testall="bonfire --node test"
alias b='bonfire --node '

alias checkErrors='bonfire -e shard -e facility -e name -e correlation_id '\''level:1 OR level:2 OR level:3 AND NOT facility:(warm-up-core OR warm-up-worker)'\'' --node '
alias checkWarn='bonfire -e shard -e facility -e name -e correlation_id  '\''level:1 OR level:2 OR level:3 OR level:4 OR level:5'\'' --node '

# bonfire quick checks
alias b.prod.pds="bonfire --node prod 'facility:pipedrive-data-synchronizer'"
alias b.prod.iam="bonfire --node prod 'facility:iam'"
alias b.prod.office="bonfire --node prod 'facility:office'"
alias b.prod.mpm="bonfire --node prod 'facility:mail-proxy-manager'"
alias b.prod.sms="bonfire --node prod 'facility:system-mail-sender'"
alias b.prod.wra1="bonfire --node prod 'facility:woodpecker-rest-api AND shard:1'"
alias b.prod.wra2="bonfire --node prod 'facility:woodpecker-rest-api AND shard:2'"
alias b.prod.plm="bonfire --node prod 'facility:promo-links-manager'"
alias b.prod.fgd="bonfire --node prod 'facility:file-generate-daemon'"
alias b.prod.bpv1="bonfire --node prod 'facility:bouncer-prospect-verifier AND shard:1'"
alias b.prod.bpv2="bonfire --node prod 'facility:bouncer-prospect-verifier AND shard:2'"
alias b.prod.wuc="bonfire --node prod 'facility:warm-up-core'"
alias b.prod.wuw="bonfire --node prod 'facility:warm-up-worker'"
alias b.prod.ods="bonfire --node prod 'facility:office-data-synchronizer'"
alias b.prod.gw="bonfire --node prod 'facility:gateway'"
alias b.prod.gcm="bonfire --node prod 'facility:gateway-cache-manager'"
alias b.prod.scm="bonfire --node prod 'facility:system-config-manager'"

# bonfire quick checks ref
alias b.ref.pds="bonfire --node ref 'facility:pipedrive-data-synchronizer'"
alias b.ref.iam="bonfire --node ref 'facility:iam'"
alias b.ref.office="bonfire --node ref 'facility:office'"
alias b.ref.mpm="bonfire --node ref 'facility:mail-proxy-manager'"
alias b.ref.sms="bonfire --node ref 'facility:system-mail-sender'"
alias b.ref.wra1="bonfire --node ref 'facility:woodpecker-rest-api AND shard:1'"
alias b.ref.wra2="bonfire --node ref 'facility:woodpecker-rest-api AND shard:2'"
alias b.ref.plm="bonfire --node ref 'facility:promo-links-manager'"
alias b.ref.fgd="bonfire --node ref 'facility:file-generate-daemon'"
alias b.ref.bpv1="bonfire --node ref 'facility:bouncer-prospect-verifier AND shard:1'"
alias b.ref.bpv2="bonfire --node ref 'facility:bouncer-prospect-verifier AND shard:2'"
alias b.ref.wuc="bonfire --node ref 'facility:warm-up-core'"
alias b.ref.wuw="bonfire --node ref 'facility:warm-up-worker'"
alias b.ref.ods="bonfire --node ref 'facility:office-data-synchronizer'"
alias b.ref.gw="bonfire --node ref 'facility:gateway'"
alias b.ref.gcm="bonfire --node ref 'facility:gateway-cache-manager'"
alias b.ref.scm="bonfire --node ref 'facility:system-config-manager'"
alias b.ref.ucm="bonfire --node ref 'facility:user-config-manager'"
alias b.ref="bonfire --node ref 'name:ref'"
alias b.ref1="bonfire --node ref 'name:ref1'"
alias b.ref1a="bonfire --node ref 'name:ref1a'"
alias b.ref1b="bonfire --node ref 'name:ref1b'"
alias b.ref1c="bonfire --node ref 'name:ref1c'"
alias b.ref1d="bonfire --node ref 'name:ref1d'"
alias b.ref1e="bonfire --node ref 'name:ref1e'"
alias b.ref1f="bonfire --node ref 'name:ref1f'"
alias b.ref1g="bonfire --node ref 'name:ref1g'"
alias b.ref1h="bonfire --node ref 'name:ref1h'"
alias b.ref1i="bonfire --node ref 'name:ref1i'"

# bonfire quick checks test
alias b.test.pds="bonfire --node test 'facility:pipedrive-data-synchronizer'"
alias b.test.iam="bonfire --node test 'facility:iam'"
alias b.test.office="bonfire --node test 'facility:office'"
alias b.test.mpm="bonfire --node test 'facility:mail-proxy-manager'"
alias b.test.sms="bonfire --node test 'facility:system-mail-sender'"
alias b.test.wra1="bonfire --node test 'facility:woodpecker-rest-api AND shard:1'"
alias b.test.wra2="bonfire --node test 'facility:woodpecker-rest-api AND shard:2'"
alias b.test.plm="bonfire --node test 'facility:promo-links-manager'"
alias b.test.fgd="bonfire --node test 'facility:file-generate-daemon'"
alias b.test.bpv1="bonfire --node test 'facility:bouncer-prospect-verifier AND shard:1'"
alias b.test.bpv2="bonfire --node test 'facility:bouncer-prospect-verifier AND shard:2'"
alias b.test.wuc="bonfire --node test 'facility:warm-up-core'"
alias b.test.wuw="bonfire --node test 'facility:warm-up-worker'"
alias b.test.ods="bonfire --node test 'facility:office-data-synchronizer'"
alias b.test.gw="bonfire --node test 'facility:gateway'"
alias b.test.gcm="bonfire --node test 'facility:gateway-cache-manager'"
alias b.test.scm="bonfire --node test 'facility:system-config-manager'"
alias b.test.ucm="bonfire --node test 'facility:user-config-manager'"
alias b.test="bonfire --node test 'name:test'"
alias b.test1="bonfire --node test 'name:test1'"
alias b.test1a="bonfire --node test 'name:test1a'"
alias b.test1b="bonfire --node test 'name:test1b'"
alias b.test1c="bonfire --node test 'name:test1c'"
alias b.test1d="bonfire --node test 'name:test1d'"
alias b.test1e="bonfire --node test 'name:test1e'"
alias b.test1f="bonfire --node test 'name:test1f'"
alias b.test1g="bonfire --node test 'name:test1g'"
alias b.test1h="bonfire --node test 'name:test1h'"
alias b.test1i="bonfire --node test 'name:test1i'"


alias ax='tmuxinator'
alias fzf='fzf --height=10'
alias z8='export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu8.56.0.23-ca-jdk8.0.302-macosx_aarch64"'
alias j8='export JDK_HOME="/Library/Java/JavaVirtualMachines/zulu8.56.0.23-ca-jdk8.0.302-macosx_aarch64"'
alias z11='export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu11.62.17-ca-jdk11.0.18-macosx_aarch64"'
alias j11='export JDK_HOME="/Library/Java/JavaVirtualMachines/zulu11.62.17-ca-jdk11.0.18-macosx_aarch64"'
alias z15='export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu15.34.17-ca-jdk15.0.4-macosx_aarch64"'
alias j15='export JDK_HOME="/Library/Java/JavaVirtualMachines/zulu15.34.17-ca-jdk15.0.4-macosx_aarch64"'
alias z16='export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu16.32.15-ca-jdk16.0.2-macosx_aarch64"'
alias j16='export JDK_HOME="/Library/Java/JavaVirtualMachines/zulu16.32.15-ca-jdk16.0.2-macosx_aarch64"'
alias z17='export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu17.40.19-ca-jdk17.0.6-macosx_aarch64"'
alias j17='export JDK_HOME="/Library/Java/JavaVirtualMachines/zulu17.40.19-ca-jdk17.0.6-macosx_aarch64"'
alias z18='export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu18.32.13-ca-jdk18.0.2.1-macosx_aarch64"'
alias j18='export JDK_HOME="/Library/Java/JavaVirtualMachines/zulu18.32.13-ca-jdk18.0.2.1-macosx_aarch64"'
alias spstart='mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Dspring.profiles.active=dev -Dlog4j.configurationFile=dev/log4j2-dev.xml"'
alias spdebug='mvn spring-boot:run -Dspring-boot.run.jvmArguments="-Dspring.profiles.active=dev -Dlog4j.configurationFile=dev/log4j2-dev.xml -Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=n,address=5005"'
alias wpmvn='mvn clean install -DskipTests -P fast-build-firefox-only'
alias woodpecker_build='cd /Users/antek/project/woodpecker/woodpecker/woodpecker-shared && mvn clean install -DskipTests && cd - && cd /Users/antek/project/woodpecker/woodpecker/woodpecker-server && mvn clean install -DskipTests && cd -'
#alias mt='mvn test -Dtest=$1'
#alias mti='mvn verify -Dit.test=$1'
alias dcu1='docker compose --file $DOCK/docker-compose.yml up -d'
alias dcu2='docker compose --file $DOCK2/docker-compose.yml up -d'
alias dcu3='docker compose --file $OMNI/docker-compose.yml up sso-login nginx-signup signup -d'
alias dcuM1='docker compose --file $OMNI/docker-compose.yml up -d'
alias dcuM1essential='docker compose --file $OMNI/docker-compose.yml up -d iam wra sms mpm ucm gcm'
alias dcu1s='docker compose --file $DOCK/docker-compose.yml stop '
alias dcu2s='docker compose --file $DOCK2/docker-compose.yml stop'
alias dcu3s='docker compose --file $OMNI/docker-compose.yml stop sso-login nginx-signup signup'
alias dcuM1s='docker compose --file $OMNI/docker-compose.yml stop'
alias vim='/opt/homebrew/bin/vim'
alias n='nvim'
alias v='vim'
alias copies='cd ~/project/woodpecker_copies/'
alias line-checker='python3.9 /Users/antek/project/utilityscripts/line-checker/line-checker.py'
alias ccd='pwd | pbcopy'
alias gdziejava="pbpaste | grep \"\.java\" | sed 's/^.* \//\/' | sed 's/\.java.*/\.java/')"

#git aliases
alias g='git'
alias gf='git fetch'
alias gl='git pull'
alias gp='git push'
alias gco='git checkout'
alias gcm='git commit -m'
alias gd='git diff'
alias gds='git diff --staged'
alias gdl='git diff --name-only'
alias gdt='git difftool'
alias gdts='git difftool --staged'
alias gdtl='git difftool --name-only'
alias glo='git log --oneline --decorate'
alias gs='git status'
alias gss='git status -s'
#alias gvim='git mergetool --no-prompt --tool=vimdiff'
alias grc='git rebase --continue'
alias gr='git rebase master'
alias gra='git rebase --abort'
alias watch='watch '

# changin theme in Alacritty
alias nnight="sed -i .log 's/cyberdream-light.toml/cyberdream.toml/' $HOME/dotfiles/alacritty/.config/alacritty/alacritty.toml && sed -i .log 's/set bg=light/set bg=dark/' $HOME/dotfiles/vim/.config/nvim/init.vim"
alias dday="sed -i .log 's/cyberdream.toml/cyberdream-light.toml/' $HOME/dotfiles/alacritty/.config/alacritty/alacritty.toml && sed -i .log 's/set bg=dark/set bg=light/' $HOME/dotfiles/vim/.config/nvim/init.vim"
alias oopacity_on="sed -i .log 's/opacity = 1.0/opacity = 0.7/' $HOME/dotfiles/alacritty/.config/alacritty/alacritty.toml"
alias oopacity_off="sed -i .log 's/opacity = 0.7/opacity = 1.0/' $HOME/dotfiles/alacritty/.config/alacritty/alacritty.toml"
alias smallfont="sed -i .log 's/size = 18/size = 14/' $HOME/dotfiles/alacritty/.config/alacritty/alacritty.toml && sed -i .log 's/x = 1/x = 2/' $HOME/dotfiles/alacritty/.config/alacritty/alacritty.toml && sed -i .log 's/style = "Light"/style = "Medium"/' $HOME/dotfiles/alacritty/.config/alacritty/alacritty.toml"
alias bigfont="sed -i .log 's/size = 14/size = 18/' $HOME/dotfiles/alacritty/.config/alacritty/alacritty.toml && sed -i .log 's/x = 2/x = 1/' $HOME/dotfiles/alacritty/.config/alacritty/alacritty.toml && sed -i .log 's/style = "Medium"/style = "Light"/' /Users/antek/dotfiles/alacritty/.config/alacritty/alacritty.toml"
#alias solar_on="sed -i .log 's/colorscheme onedark/colorscheme solarized/g' $HOME/dotfiles/vim/.config/nvim/init.vim && sed -i .log 's/set bg=dark/set bg=light/' $HOME/dotfiles/vim/.config/nvim/init.vim"
#alias solar_off="sed -i .log 's/colorscheme solarized/colorscheme onedark/g' $HOME/dotfiles/vim/.config/nvim/init.vim && sed -i .log 's/set bg=light/set bg=dark/' $HOME/dotfiles/vim/.config/nvim/init.vim"
alias naruto='/Users/antek/Desktop/naruto/Arena-Games.app/Contents/MacOS/Arena-Games'
alias open!='xattr -cr '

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


#kubectl, k8s, kubernetes completion
source <(kubectl completion zsh)
alias k='kubectl'
alias k.ref='kubectl --kubeconfig /Users/antek/.kube/config.woodpecker -n woodpecker'
alias k.ref2='kubectl --kubeconfig /Users/antek/.kube/config.woodpecker -n woodpecker-ref-2'
alias k.test='kubectl --kubeconfig /Users/antek/.kube/config.woodpecker -n woodpecker-test'
alias k.x='kubectl --kubeconfig /Users/antek/.kube/config.woodpecker'
alias k.moj='k.x --namespace woodpecker-privileged'
alias k.lo='kubectl --kubeconfig /Users/antek/.kube/config'
alias k.emt1='kubectl --kubeconfig /Users/antek/.kube/config.emt1'

# universal-ctags (which is easier than normal one)
alias ctags='/opt/homebrew/opt/universal-ctags/bin/ctags'

#YouTube download and format
alias youtube-dl='python3 /usr/local/bin/youtube-dl'
alias youtube_download_with_format='python3 /usr/local/bin/youtube-dl -F $1'
# a potem "-f i liczba wyboru z poprzedniej komendy"

#format file to mp3
alias format='cd ~/Documents/videoToAudioCodec/ && echo -n "./ffmpeg -i $1  -c:v copy -c:a libmp3lame -q:a 4 $2"'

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
