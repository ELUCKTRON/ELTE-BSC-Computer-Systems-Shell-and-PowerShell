#!/bin/sh

if [ "$#" -eq 0 ]
then

echo "please give Nth Even Number"

read number

else

number="$1"

fi

counter=0
result=0

while [ $counter -ne $number ]

 do 
   counter=$( expr "$counter" + 1)      
   result=$( expr "$result" + 2 )
 done

echo "$result"
