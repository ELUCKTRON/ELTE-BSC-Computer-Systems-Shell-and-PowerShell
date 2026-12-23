#!/bin/sh

if [ $# -ne 0 ] && [ -f $1 ]
then
echo exist

W=$2

grep -c "^$W\b" "$1"

else

echo "file does not exist"

fi

