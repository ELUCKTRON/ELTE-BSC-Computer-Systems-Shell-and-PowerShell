#!/bin/sh
for i in `seq 100`
do
	if test `expr $i % 3` -eq 0
	then 
		echo $i
	fi

done
