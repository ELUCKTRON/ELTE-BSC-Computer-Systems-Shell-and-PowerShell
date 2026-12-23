#!/bin/sh

while read -r line
do

highest=$( echo $line |  tr ' ' '\n' | sort -n | xargs | cut -f3 -d' ' )
echo $highest

done < $1
