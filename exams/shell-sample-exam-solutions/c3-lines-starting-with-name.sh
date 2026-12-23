#!/bin/sh

file=$1
name=$2

if [ -f $file ] && [ "$#" -ne 0 ]
then

cat "$file" | grep -w "^$name"

else
	echo "file does not exist"
fi
