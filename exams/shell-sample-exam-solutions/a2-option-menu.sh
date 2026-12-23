#!/bin/sh

if [ $# -eq 0 ] 

then

echo "type -g -l -w -? -end"
while read x
do
echo "type -g -l -w -? -end"
case $x in 
	"-g" ) echo "greetings" ;;
	"-l" ) ls ;;
        "-w" ) whoami ;;
	"-?" ) echo	" your parameters needs to be -g or -l -w or -end " ;;
        "-end" ) exit ;;
        *) echo "wrong type "
  esac
done



else

case $1 in 
	"-g" ) echo "greetings" ;;
	"-l" ) ls ;;
        "-w" ) whoami ;;
	"-?" )	echo " your parameters needs to be -g or -l -w or -end " ;;
        "-end" ) exit ;;
*) echo "wrong type "
esac
fi
