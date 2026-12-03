#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# Binds ctrl+Q to exit
stty -ixon
bind -x '"\C-q": exit'

# Start SSH agent if not running
if [ -z "$SSH_AUTH_SOCK" ]; then
   eval "$(ssh-agent -s)" > /dev/null
fi

# Add custom scripts to source
export PATH="$HOME/ArchX13/scripts:$PATH"

alias l='lsd -l'

eval "$(starship init bash)"
