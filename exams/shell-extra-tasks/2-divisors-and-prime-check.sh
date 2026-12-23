#!/bin/sh

if [ $# -eq 0 ]
then
read number
else
number=$1
fi
isPrime="True"
divisors=""
for i in `seq 2 $( expr "$number" - 1 ) `
do

remainder=$( expr "$number" % "$i" )
if [ "$remainder" -eq 0  ]
then
isPrime="False"
divisors="$divisor""$i"

echo $divisors

fi
done

echo $isPrime
