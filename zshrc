# wae's zshrc
# <wae@vsdev.org>
# 
# Revision Aleph-null
#
# See the readme for full particulars.
# Licensed under the WTFPL.  You just DO WHAT THE FUCK YOU WANT TO.

HISTFILE=~/.zhistory.$(hostname)
HISTSIZE=10000
SAVEHIST=10000

setopt auto_cd          # Type in a directory name and be taken there
setopt extended_glob    # Use extended globbing to be lazier
setopt notify           # Notify me when a job changes status
unsetopt beep           # Don't beep.
unsetopt no_match       # No error on a bad match.
setopt complete_in_word # Complete on <tab> in the middle of a word.
setopt extended_history # Save times into the history.
setopt append_history   # And append to the global history list.
setopt no_clobber       # Don't truncate or clobber files.
setopt correct          # Correct my spelling.
bindkey -e              # Emacs keybindings, because vim is for chumps.

# Load these completers.
zstyle ':completion:*' completer _expand _complete _approximate _ignored _match

# Count these as constituents of a file name.
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z} r:|[._-+]=* r:|=*' '' '' ''

# The relevant info is all in this file.
zstyle :compinstall filename '/home/wae/.zshrc'

# Set up the completion initializer to load, then load it.
autoload -Uz compinit
compinit

# Set up platform specific aliases.  Options subtly differ between ls on Darwin
# and Linux (and probably others as well).
case `uname` in
  "Linux")
    alias 'ls'='ls -CGFv --color=auto'
    alias 'la'='ls -CGFlAihv --color=auto'
    alias 'll'='ls -CGFlihv --color=auto'

    # For Wintendo migrants.
    alias 'dir'='ls -CGFlihv --color=auto'

    # Debian-like systems have /etc/debian_version, but others do not.
    # Fedora-like systems have /usr/bin/yum, but others do not.  (You
    # can install apt-rpm on rpm-based systems for that Debian feel, but
    # I don't.  I never could make it work right.)
    if [ -f /etc/debian_version ] ; then
      alias 'pkgadd'='sudo apt-get install'
      alias 'pkgrm'='sudo apt-get remove'
      alias 'pkgpurge'='sudo apt-get purge'
      alias 'pkgfind'='apt-cache search'
      alias 'pkginfo'='apt-cache show'
      alias 'pkgupdate'='sudo apt-get update'
      alias 'up2date'='sudo apt-get dist-upgrade'
    elif [ -f /usr/bin/yum ] ; then
      alias 'pkgadd'='sudo yum install'
      alias 'pkgrm'='sudo yum remove'
      alias 'pkgfind'='yum search'
      alias 'pkginfo'='yum info'
      alias 'pkgupdate'='sudo yum update'
    fi

    # Gargantuan path, broken up for readability.
    export PATH=/usr/local/bin:/usr/bin
    export PATH=$PATH:/usr/X11R6/bin:/bin:/usr/sbin:/sbin
    export PATH=$PATH:/usr/games:$HOME/bin
    ;;
  "Darwin") # Mac OS X, assumes MacPorts, X11 are installed
    alias 'ls'='ls -CFGv'
    alias 'la'='ls -CFGlAihv'
    alias 'll'='ls -CFGlihv'

    # For Wintendo users
    alias 'dir'='ls -CFGlihv'

    alias 'hostname'='hostname -s'

    alias 'seq'='/opt/local/bin/gseq'

    # NB probably need to update the texlive part of the path; newer distros
    # need different path.
    export PATH=/usr/local/texlive/2009/bin/universal-darwin:/usr/X11R6/bin
    export PATH=$PATH:/usr/local/bin:/opt/local/bin:/usr/bin:/bin:/usr/sbin
    export PATH=$PATH:/sbin:$HOME/bin
    ;;
esac

alias 'c'='clear'
alias 'cls'='clear'
alias 'nuke'='\rm -rf'
alias 'slay'='kill -9'
alias 'ed'='ed -p "ed: "'
alias 'purge-backups'='~/.zsh/purge-backups.sh'

# Environment variables and other useful things; change as desired
export PAGER=less
export SHELL=/bin/zsh
export MAILER=mutt
export SVN_EDITOR=mg
export EDITOR=mg

# Dynamically set the title of xterm and rxvt windows.  Mac OS X Terminal.app
# self identifies as an xterm on recent versions (back to 10.3?) and as vt100
# on earlier versions (I'm not 100% about this), but that can be changed.
function precmd() {
  case $TERM in
    xterm* | rxvt*)
      print -Pn "\e]0;%n@%M[%l] (%~)\a"
      ;;
    *)
      # Do nothing if it's not an xterm or rxvt.
      ;;
  esac
}

# If you use full emacs, you can start the server in your init.el and then
# use this command to blast files into an existing editor session.  Very
# cool.
function ec { emacsclient --no-wait "$PWD/$1" }

# You can also create archives.  I'm a tbz man myself, but tgz is also there.
function tbz() {
  tar cjf $1.tbz $1
}
function tgz() {
  tar czf $1.tgz $1
}

function txz() {
  tar cJf $1.txz $1
}

# Unarchive files.  I work with tar.bz2, tar.gz, and tar.lzma for the most
# part, and for WinDOS compatibility I use tbz and tgz extensions for those
# archive types.  You have to install lzma from the archives on Debian and
# via the `xz-lzma-compat` package on Fedora.
function extr () {
  EXTN=$(echo $1 | sed 's;[^.]*\.\(.*\);\1;')

  case $EXTN in
    "tar.bz2"|"tbz")
      tar xjf $1
      ;;
    "tar.gz"|"tgz")
      tar xzf $1
      ;;
    "tar.lzma")    # we must extract then unbundle; tar xaf loses on Debian
      unlzma -c $1 | tar xf -
      ;;
  esac
}

# The prompts are very simple.
PROMPT="%(?..!%? )h%h %n@%m%(!.#.%%) "
RPROMPT=" %~ %T"
PS2="%_] "

# Emacs shell buffer says it's "dumb," so let's compensate.  You can also do
# M-x ansi-term and use a real terminal.
if [ $TERM == "dumb" ] ; then
    unalias ls
    unalias la
    RPROMPT=
fi

export PROMPT
export PS2

#### Minor Hacks and Other Insanity
# Minor Ssh/Debian Fix, May No Longer Be Needed
bindkey  backward-delete-char
export LC_COLLATE="C" # collate files the way you'd expect them to be
                      # collated

echo "Welcome home.
"
