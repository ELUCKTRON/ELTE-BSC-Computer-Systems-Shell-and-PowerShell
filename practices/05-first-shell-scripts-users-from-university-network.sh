#!/bin/sh

echo "people who are using a 157.181 (local) IP are: "

who | grep "157\.181" | cut -f1 -d" " | sort -u