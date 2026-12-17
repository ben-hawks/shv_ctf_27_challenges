# ~/.bashrc -- carried over from my old lab workstation (2019)

# Greet me
echo "Welcome back, $USER! It is $(date +%A), let's compute something."

# Flow control off, so Ctrl-S searches history forward instead of freezing the terminal
stty -ixon

# Up/down arrows search history by prefix
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# My own tools first
export PATH="$HOME/bin:$PATH"
export EDITOR=vim

alias ll='ls -lh'
alias sq='squeue --me'

PS1='[\u@\h \W]\$ '
