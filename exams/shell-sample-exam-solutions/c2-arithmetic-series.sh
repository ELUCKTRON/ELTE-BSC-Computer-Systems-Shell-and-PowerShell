#!/bin/sh

last=$( expr \( \( "$1" - 1 \) \*  4 \) + 3 )

for x in `seq 3 4 "$last"`
do

	if [ $x -eq $last ]
	then
		echo -n "$x"
	else
		echo -n "$x"","
	fi

done

echo "\n"
