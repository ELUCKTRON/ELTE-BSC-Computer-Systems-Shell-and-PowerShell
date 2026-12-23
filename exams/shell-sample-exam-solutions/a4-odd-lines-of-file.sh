#!/bin/sh

count=1

while read -r line
do

if [ $( expr "$count" % 2) -ne 0  ]
then
echo "$line"
count=$( expr "$count" + 1 )
else
count=$( expr "$count" + 1 )
fi

done < $1
