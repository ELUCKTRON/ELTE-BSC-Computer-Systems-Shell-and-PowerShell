#!/bin/sh


for x in `seq $1`
do
    for y in `seq $2`
        do
         if [ "$x" -eq 1 ] || [ "$x" -eq "$1" ] 
         then 
           echo -n "A"
         else
         
         # the last column is $2, not $1
         if [ "$y" -eq 1 ] || [ "$y" -eq "$2" ]
          then 
          echo -n "A"
          else
          echo -n " "
         fi

         fi

          done 
echo ""

done
