#!/bin/sh


for file in *.db; do
  cat "$file" >> /home/lightsoff/.config/FreeTube/playlists.db
done
