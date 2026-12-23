#!/bin/sh

if test $# -eq 0
 then 
	echo "you need to write some names"
	echo "type the number of names you want to write"
	read number
	i=0

  while [ "$i" -lt "$number" ]
 do
    namecounter=$(expr "$i" + 1)
    echo "Please write name $namecounter"
    read name
    set -- "$@" "$name"
    i=$(expr "$i" + 1)
  done

  for name in "$@"; do
    echo ""
    echo "     Searching for $name : "
    found=$(getent passwd | grep " $name:")
    if [ -n "$found" ]; then
      echo "$found"
    else
      echo "$name not found"
    fi
  done

 else 

    for name in "$@"; do
    echo ""
    echo "     Searching for $name : "
    found=$(getent passwd | grep " $name:")
    if [ -n "$found" ]; then
      echo "$found"
    else
      echo "$name not found"
    fi
  done


fi

