# ~/.bashrc: executed by bash(1) for non-login shells.

####################################################################
# Depois de qualquer alteracao no bashrc, e preciso rodar o comando
# source ~/.bashrc
# no terminal para aplicar as alteracoes.
####################################################################

# Cores
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
MAGENTA="\e[35m"
CYAN="\e[36m"
WHITE="\e[37m"

# Negrito
BOLD="\e[1m"

# Reset
RESET="\e[0m"

# Note: PS1 is set in /etc/profile, and the default umask is defined
# in /etc/login.defs. You should not need this unless you want different
# defaults for root.
# PS1='${debian_chroot:+($debian_chroot)}\h:\w\$ '
# PS1='\u --> \w '
#PS1='\[\e[1;31m\]root!\e[0m\]:\[\e[1;33m\]\w\[\e[0m\]:\[\e[1;32m\]\$\[\e[0m\] '
PS1="\[${BOLD}${RED}\]root!\[${RESET}\]:\[${YELLOW}\]\w\[${RESET}\]:\[${GREEN}\]\$\[${RESET}\] "
# umask 022

# You may uncomment the following lines if you want `ls' to be colorized:
export LS_OPTIONS='--color=auto'
# eval "$(dircolors)"
alias ls='ls $LS_OPTIONS'
alias ll='ls $LS_OPTIONS -l'
alias l='ls $LS_OPTIONS -lA'
#
# Some more alias to avoid making mistakes:
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

###################################################################################
# Corrigindo o problme:
# dpkg: aviso: 'ldconfig' não encontrado no PATH ou não é executável
# dpkg: aviso: 'start-stop-daemon' não encontrado no PATH ou não é executável
# dpkg: erro: 2 programas esperados não encontrados no PATH ou não são executáveis
# Nota: o PATH da raiz usualmente deveria conter /usr/local/sbin, /usr/sbin e /sbin
###################################################################################

export PATH=$PATH:/usr/local/sbin:/usr/sbin:/sbin
