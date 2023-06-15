#!/bin/bash

# Make output directory if it doesn't already exist
mkdir -p /home/ryujin/pokefetch/output

# Prepend 10 blank lines for nice formatting next to image
echo > /home/ryujin/pokefetch/output/stats.txt
for ((i=0; i<9; i++));
do
	echo >> /home/ryujin/pokefetch/output/stats.txt
done

rm "/home/ryujin/pokefetch/imgs/image.png"

# Get pokemon stats and output to file
python3.11 ~/pokefetch/pokefetch.py ${1:-Random} # >> output/stats.txt

# Format input for image
POKEMON=${1:-Random}     # '$@' refers to command line argument
POKEMON=${POKEMON[@]^}    # This converts to Title Case
if [ $POKEMON == "Ho-oh" ] ; then
	POKEMON="Ho-Oh"
# This won't work, need to handle space separated args eventualy
# For now just input names like Mr.Mime with no spaces
elif [ $POKEMON == "Mr. Mime" ] ; then
	POKEMON="Mr.Mime"
fi

# Get image and output to file
catimg "/home/ryujin/pokefetch/imgs/image.png" # > output/image.txt

# Print image and stats side by side
#pr -mts output/image.txt output/stats.txt
