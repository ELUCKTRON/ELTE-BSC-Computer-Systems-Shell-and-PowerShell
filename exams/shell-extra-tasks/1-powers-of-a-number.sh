#!/bin/sh

if [ $# -lt 2 ]
then
echo give me 2 number
echo first number
read number1
echo second number
read number2

else 

number1=$1
number2=$2

fi

result=1
# the variables are used here, so numbers that are typed in work too
for i in `seq "$number2"`
do

result=$( expr "$result" \* "$number1" )

echo -n " "$result""

done
echo "\n"