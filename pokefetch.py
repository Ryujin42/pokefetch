import pokebase as pb
import requests
import random
import sys

import numpy as np
from PIL import Image

######## Get Pokemon Name ########
if len(sys.argv) < 2:
    poke = "random" # input("Enter the name of the pokemon to look up: ").title()

# Two Word Names Like Mime Jr.
elif len(sys.argv) == 3:
	poke = (sys.argv[1] + " " + sys.argv[2])

else:
	poke = sys.argv[1]

pkmid = random.randint(1, 1010)


######## Get Image ########
female = random.randint(0, 1)
shiny = random.randint(0, 100)

base_url = f"https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/"
image_url = ""
if shiny == 0:image_url += "shiny/"
if female == 0 and requests.get(f"{base_url}female/{pkmid}.png").status_code == 200:
	image_url += "female/"
image_bytes = requests.get(f"{base_url}{image_url}{pkmid}.png")

with open(f"/home/ryujin/pokefetch/imgs/image.png", 'wb') as file:
    file.write(image_bytes.content)

im = Image.open("/home/ryujin/pokefetch/imgs/image.png")
im2 = im.crop(im.getbbox())
im2.save("/home/ryujin/pokefetch/imgs/image.png")


