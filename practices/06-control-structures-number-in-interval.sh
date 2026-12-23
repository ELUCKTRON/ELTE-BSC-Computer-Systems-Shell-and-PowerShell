#!/bin/sh

if [ $# -eq 0 ]
then 
	echo need value
	read value
else
	value=$1
fi

if `echo $value | grep "^[0-9]\+$" >> /dev/null`
then
	if [ "$value" -lt 10 -a "$value" -gt 5 ]
	then echo ok
	else echo out
	fi
else
	echo its not number
fi

