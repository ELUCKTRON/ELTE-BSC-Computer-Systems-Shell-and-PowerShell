#!/bin/sh


sum=0

while read -r line
do

echo "$line"

x=$( echo "$line" | cut -f2 -d',' )
echo $x

sum=$( expr "$x" + "$sum"  )

done < $1

echo "$sum"
