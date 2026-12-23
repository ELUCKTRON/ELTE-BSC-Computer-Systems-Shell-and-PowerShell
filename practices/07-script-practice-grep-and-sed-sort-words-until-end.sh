#!/bin/sh

if [ -f file ] 
then
rm file
fi

read x
while test $x != "end"
do
	echo $x >> file
	read x
done

if [ -f file ] 
then
sort file
else
	echo error
fi
