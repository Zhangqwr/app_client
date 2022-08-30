#!/usr/bin/env zsh
set -e

flutter build web --release --web-renderer html
rsync --delete -e "ssh" -aztH --progress  ./build/web/*  durian9:/data/mobile