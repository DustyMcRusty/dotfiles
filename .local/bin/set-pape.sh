#!/bin/sh

set -euo pipefail

# Simple wrapper around swaybg.
# Kills off any active instances of swaybg and creates a new one with the
# desired wallpaper. Also automatically makes a symlink of the chosen wallpaper
# in the home folder in order to make sway automatically use it every time it
# starts.
# echo $HOME

DSCR_ARG_PAPE=""
DSCR_ARG_NOTPAPE=""

for arg in $@; do
	if [ -f $arg ]; then
		DSCR_ARG_PAPE=$(realpath $arg)
	else
		DSCR_ARG_NOTPAPE="$DSCR_ARG_NOTPAPE $arg"
	fi
done
echo "Done with loop..."

killall -q swaybg || true

echo "Running swaybg..."
nohup swaybg -i $DSCR_ARG_PAPE $DSCR_ARG_NOTPAPE > /dev/null &

echo Making link...
ln -sf $DSCR_ARG_PAPE $HOME/current-pape

echo "Done!"
