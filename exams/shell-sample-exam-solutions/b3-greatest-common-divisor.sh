#!/bin/sh

if [ $# -eq 0 ]
then
echo "no number"

else

number1=$1
number2=$2

remainder=$( expr "$number1" % "$number2" )

while [ $remainder -ne 0 ]
do

remainder=$( expr "$number1" % "$number2" )

echo $remainder

number1=$number2
number2=$remainder

done

echo $number1

fi

