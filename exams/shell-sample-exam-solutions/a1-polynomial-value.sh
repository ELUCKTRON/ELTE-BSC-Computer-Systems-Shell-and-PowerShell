#!/bin/sh

if [ $# -eq 0 ]
then 
	echo "Please Type A Number : " 
 	read P
	
	 result=$( expr 5 \* "$P" \* "$P" + 3 \* "$P" + 1 )
	
echo $result

else

P=$1
 result=$( expr 5 \* "$P" \* "$P" + 3 \* "$P" + 1 )

echo $result

fi
