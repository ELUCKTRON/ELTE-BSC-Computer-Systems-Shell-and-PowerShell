#!/bin/sh


nonumber=$(grep -v '[0-9]' "$1")

echo "$nonumber" > temp.txt

while read -r line
do

count=$( expr $(echo "$line" | wc -c ) - 1 )
if [ "$count" -eq 5 ] 
then
echo "$line"

fi

done < temp.txt

rm temp.txt