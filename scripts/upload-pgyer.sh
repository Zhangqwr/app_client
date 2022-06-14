#!/usr/bin/env zsh
set -e

FILE=$1

curl --retry 3 --progress-bar -F "file=@$FILE" -F "_api_key=7bd1e321cd608de4d0d0a6f69143a4c6" https://www.pgyer.com/apiv2/app/upload