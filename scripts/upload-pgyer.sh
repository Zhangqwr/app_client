#!/usr/bin/env zsh
set -e

FILE=$1

curl -F "file=@$FILE" \
 -F "uKey=37a27cbe3e609b2e14a20f967038e299" \
 -F "_api_key=732a6b37099064bfc2aa823458f2c217" \
 https://upload.pgyer.com/apiv1/app/upload