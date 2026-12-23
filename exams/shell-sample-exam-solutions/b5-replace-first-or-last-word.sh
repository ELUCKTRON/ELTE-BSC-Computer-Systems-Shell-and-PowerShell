#!/bin/sh

echo "" > temp.txt

while read -r line
do

 first=$( echo "$line" | cut -f1 -d" " )
 last=$( echo "$line" | rev | cut -f1 -d" " | rev )
 
 echo "$line"
 echo "$first"
 echo "$last"



  if test "$first" = "$2" || test "$last" = "$2"
   then

     newline=$( echo "$line" | awk -v word_to_replace="$2" -v replacement_word="$3" '{ if ($1 == word_to_replace) $1 = replacement_word; if ($NF == word_to_replace) $NF = replacement_word; print }')

     echo "changed"
     echo "$newline" >> temp.txt

   else
        
     echo "$line" >> temp.txt

   fi

done < $1
