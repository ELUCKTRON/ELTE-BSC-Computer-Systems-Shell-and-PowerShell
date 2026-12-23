#!/bin/sh

echo "" > short.txt
while read -r line
do
shortline=$( echo $line | cut -f1-5 -d' ' )

echo $shortline >> short.txt
done < $1

cat short.txt
