first download the html, from source page as your_file.html

then run yt_fetch.sh from freetube directory to get the youtube playlists link from yourfilehtml

and now export_takeout.sh from teh freetube directory, cookies.txt needs to be on downloads directory or else need to change the location on the script, this saves the csv files to playlists directory

now copy takeout playlists csv to the same playlists directory on freetube directory

after copying there seems to be duplicate files, remove them using remove_duplicates.sh

now run freetube-import after installing using uv and doing some things to make it accessible through terminal and now, run freetube-import

now run import_to_db.sh, this creates a database directory and uses the freetube-import directly through the script just ensure that freetube-import can be run directly, it i think saves db files to database directory as well, takes some time


and then this:

cat database/*.db >> ~/.config/FreeTube/playlists.db



