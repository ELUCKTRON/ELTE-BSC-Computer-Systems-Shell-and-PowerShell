#!/bin/sh



if [ "$2" -lt "$1" ]
then
number1="$2"
number2="$1"

else
number1="$1"
number2="$2"

fi

result=""

for x in `seq "$number1" "$number2"`

do

if [ -z "$result" ]
then

result=$(expr "$x" \* "$x")

else


result="$result",$(expr "$x" \* "$x")

fi

done

echo "$result"