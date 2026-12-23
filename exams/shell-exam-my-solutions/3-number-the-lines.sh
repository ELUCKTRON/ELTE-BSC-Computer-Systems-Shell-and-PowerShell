#!/bin/sh

if [ "$#" -ne 0 ] || [ -f "$1" ]
then

count=1
while read -r list
do

echo "$count"'.' "$list"	

count=$( expr "$count" + 1 )

done < "$1"

else

	echo "this is error message no file given "

fi
