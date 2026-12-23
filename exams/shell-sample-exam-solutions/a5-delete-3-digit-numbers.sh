#!/bin/sh

while read -r line
do

echo "$line" | sed -E ':a; s/(^|[^0-9])[0-9]{3}([^0-9]|$)/\1\2/; ta'
# remove only numbers with exactly 3 digits: no digit before or after them

done < "$1"
