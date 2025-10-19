#!/bin/bash
shopt -s extglob

## TWEAKABLE OPTIONS ##
# Program used to generate digest files (I recommend sha1sum, as the
# other scripts use it too)
DIGEST=sha1sum

#Install and update the dotfiles distribution. These only work from within a
#WC of the files.

# Check the digest of a file and compare it to that of an existing file in
# the home directory.
#
# Retval is 1 if files are different (or given file doesn't exist) and 0
# otherwise.
function digverify() {
  if [ -z $1 ] ; then
    DIFFERENT=1
  fi

  REPO=$($DIGEST $1 | sed 's;  .*;;')
  WILD=$($DIGEST ~/.$1 | sed 's;  .*;;')

  if [ $REPO != $WILD ] ; then
    DIFFERENT=1
  else
    DIFFERENT=0
  fi

  return $DIFFERENT
}

# Update via svn.
function update() {
  svn update
}

function install() {
  rm -rf ~/.zsh
  rm -rf ~/.emacs.d
  rm -rf ~/.fluxbox

  cp zshrc ~/.zshrc
  svn export zsh ~/.zsh
  cp zlogin ~/.zlogin
  cp zlogout ~/.zlogout
  cp emacs ~/.emacs
  svn export emacs.d ~/.emacs.d
  svn export fluxbox ~/.fluxbox
  cp xmodmaprc ~/.xmodmaprc
  cp xinitrc ~/.xinitrc
  cp xresources ~/.xresources

  chmod +x ~/.xinitrc
}

case $1 in
"-u")
  update
    ;;
  "-i")
    install
    ;;
  *)
    echo "usage: ./install.sh (-i|-u)"
    exit 1
esac
