export LC_ALL=en_US.UTF-8
export REQUESTS_CA_BUNDLE=/Users/antek/Documents/woodi_things/auth/authority.pem
export ECLIPSE_HOME="/Applications/Eclipse.app/Contents/Eclipse"


# get current branch in git repo
function parse_git_branch() {
	BRANCH=`git branch 2> /dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/\1/'`
	if [ ! "${BRANCH}" == "" ]
	then
		STAT=`parse_git_dirty`
		echo "[${BRANCH}${STAT}]"
	else
		echo ""
	fi
}

# get current status of git repo
function parse_git_dirty {
	status=`git status 2>&1 | tee`
	dirty=`echo -n "${status}" 2> /dev/null | grep "modified:" &> /dev/null; echo "$?"`
	untracked=`echo -n "${status}" 2> /dev/null | grep "Untracked files" &> /dev/null; echo "$?"`
	ahead=`echo -n "${status}" 2> /dev/null | grep "Your branch is ahead of" &> /dev/null; echo "$?"`
	newfile=`echo -n "${status}" 2> /dev/null | grep "new file:" &> /dev/null; echo "$?"`
	renamed=`echo -n "${status}" 2> /dev/null | grep "renamed:" &> /dev/null; echo "$?"`
	deleted=`echo -n "${status}" 2> /dev/null | grep "deleted:" &> /dev/null; echo "$?"`
	bits=''
	if [ "${renamed}" == "0" ]; then
		bits=">${bits}"
	fi
	if [ "${ahead}" == "0" ]; then
		bits="*${bits}"
	fi
	if [ "${newfile}" == "0" ]; then
		bits="+${bits}"
	fi
	if [ "${untracked}" == "0" ]; then
		bits="?${bits}"
	fi
	if [ "${deleted}" == "0" ]; then
		bits="x${bits}"
	fi
	if [ "${dirty}" == "0" ]; then
		bits="!${bits}"
	fi
	if [ ! "${bits}" == "" ]; then
		echo " ${bits}"
	else
		echo ""
	fi
}

[ -f /usr/local/etc/bash_completion ] && . /usr/local/etc/bash_completion || {
    # if not found in /usr/local/etc, try the brew --prefix location
    [ -f "$(brew --prefix)/etc/bash_completion.d/git-completion.bash" ] && \
        . $(brew --prefix)/etc/bash_completion.d/git-completion.bash
}

export PS1="\[\e[32;40m\]\u\[\e[m\]@\[\e[32m\]\h\[\e[m\]:\w \[\e[31m\]\`parse_git_branch\`\[\e[m\]\\$ "
alias l='ls -lAFGh'
alias ll='ls -gGh'
alias lol='tree -LpCh 7' 

SELENIUM='/Users/antek/project/TestWoodpecker'
WOOD='/Users/antek/project/Woodpecker'
WOOD2='/Users/antek/project/Woodpecker_copy/woodpecker'
UTILS='/Users/antek/project/utilityscripts'
ECLIM='/Applications/Eclipse.app/Contents/Eclipse/eclimd'
BONFIR='/Users/antek/project/utilityscripts/bonfire/'
DOCK='/Users/antek/project/Woodpecker/woodpecker/dev'
VISUALVM='/Users/antek/project/visualvm/visualvm_20/bin'

alias selenium='cd $SELENIUM'
alias wood='cd $WOOD'
alias wood2='cd $WOOD2'
alias utils='cd $UTILS'
alias eclim='cd $ECLIM'
alias bonfir='cd $BONFIR'
alias dock='cd $DOCK'
alias visualvm='cd $VISUALVM'


alias ducks='du -csh . | sort -hr | head -n 20'
alias ccsv='/Users/antek/project/scripts/csv_creator.bash'

#Radka database
alias dblocal='docker container exec -it wp-postgres psql -d woodpecker -U maco'
alias dbref='docker container exec -it wp-postgres psql -h db-test1.prod.woodpecker -U antek.antoniow -d woodpecker'

#bonfire
alias bonerr='bonfire --node prod "Severity:ERROR OR _exists_:StackTrace" -e name'
test -e "${HOME}/.iterm2_shell_integration.bash" && source "${HOME}/.iterm2_shell_integration.bash"




# gitr odświeżenie brancha
gitr() {
    if [[ -n "$1" ]]; then
       echo "Nazwa brancha jest nieporzebna - polecenie odświeża aktualniego brancha"
       return
   fi

   git checkout -f -q > /dev/null
   git pull
}
# gitp pull jakiegoś konkretnego brancha
gitp() {
   if [ -n "$2" ]; then
       echo "Zła nazwa brancha"
       return
   fi

   BRANCH_NAME=$1
   if [[ -z "$BRANCH_NAME" ]]; then
       echo "Pusta nazwa brancha"
       return
   fi

   if [ "$BRANCH_NAME" = "master" ]; then
        wood && git checkout -f -q > /dev/null
        git checkout master && git pull
        return
    fi

   wood && git checkout -f -q > /dev/null
   git checkout -q master && git pull -q && \
   git checkout $BRANCH_NAME && git pull
}
# gitpd git pull z cośkiem na dockerze
gitpd() {
  gitp $1

   if [ -n "$2" ]; then
       echo "Zła nazwa brancha"
       return
   fi

   BRANCH_NAME=$1
   if [[ -z "$BRANCH_NAME" ]]; then
       echo "Pusta nazwa brancha"
       return
   fi

  if ! [[ `docker container ps -q` ]]; then
    echo "Nie wykonano altera - docker nie stoi"
    return
 fi

  docker container exec -i wp-postgres psql -d woodpecker -U maco < ./woodpecker/db/alter.sql && \
  echo && \
  echo && \
  echo "Zakończono pomyślnie alterowanie bazy"
}
# docker chuju wstań, uruchamia dockera
docker() {
	if [[ $@ == "chuju wstań" ]]; then
        command docker-compose up
    else
        command docker "$@"
    fi
}
#must have ! włączanie L's theme
L() {
    afplay ~/project/fun_things/L\'s\ Theme/Death\ Note\ Soundtrack\ -\ L\'s\ Theme.mp3 &
}
opens() {
LINK=$2
ILE=$1
for i in {1..$ILE}; do
	wget -q $LINK
	sleep 2
	pkill -9 wget
done
}

bouncer() {
EMAIL=$1
curl -s --header "Authorization:Basic Ojh4d1JFampqaGxBV2tlU210ZDhYNmhDOE8zS0J4b3FvSlVXbnpDZzA=" https://api.usebouncer.com/v1/email/verify?email=$EMAIL | jq
}
pretty_csv(){
    column -t -s $'\t' -n "$@" | less -F -S -X -K
}
ssh-add -K ~/.ssh/id_ed25519




UTILS='/Users/antek/project/utilityscripts'

for possiblyDir in $UTILS/_*; do
    if [[ -d "$possiblyDir" && ! -L "$possiblyDir" ]]; then
        source $possiblyDir/*
    fi
done



