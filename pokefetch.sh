#!/bin/bash

# Make output directory if it doesn't already exist
mkdir -p /home/ryujin/informatique/perso/pokefetch/output
rm "/home/ryujin/informatique/perso/pokefetch/imgs/image.png"

# Get pokemon image
python ~/informatique/perso/pokefetch/pokefetch.py ${1:-Random} # >> output/stats.txt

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

# clear term and output image
clear
echo 
catimg "/home/ryujin/informatique/perso/pokefetch/imgs/image.png" # > output/image.txt

