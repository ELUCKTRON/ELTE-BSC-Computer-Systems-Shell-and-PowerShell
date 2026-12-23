#!/bin/sh

if [ "$#" -eq 0 ] || ! [ "$1" -eq "$1" ] 2>/dev/null
then

echo "0 or not a number" 

else

faktorial=1

for i in `seq $1`

do
faktorial=$( expr "$i" \* "$faktorial" )
done

echo $faktorial 

fi


