#!/bin/bash

# The most barebones xinitrc I can run.

xmodmap ~/.xmodmaprc
xrdb ~/.xresources
wmclock &
wmacpi &
wmwave &
exec fluxbox
