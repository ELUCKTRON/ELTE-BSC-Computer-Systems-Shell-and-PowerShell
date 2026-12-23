#!/bin/sh

if [ $# -eq 0 ]
then
echo write 3 numbers 1 by 1
read number1
read number2
read number3

else 
number1=$1
number2=$2
number3=$3

fi


line="$number1 $number2 $number3"

echo "$line" | tr ' ' '\n' | sort -n | xargs