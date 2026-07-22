#!/bin/bash
echo "Build new version?"
read -p "[y\n]: " input
if [ "$input" = "y" ]; then
	echo "Building"
	gcc `pkg-config --cflags gtk4` main.c -o a.out `pkg-config --libs gtk4`
else
	echo "Aborted"
fi
echo "Done"
	