##################################################################
#
#         .zlogout file
#
#         Read in when you log out.
#
##################################################################

# Delete the files older than 14 days from 'chaff' folder
if [ -d ${HOME}/junk ] ; then
   setopt NOGLOB 
   find ${HOME}/.chaff -ctime +14 \! -name .chaff -exec /bin/rm -rf {} \; 
fi

clear
