#!/usr/bin/env zsh
set -e

#工作目录，工程根目录
WORKING_DIRECTORY=$(pwd)

#flutter build ipa \
# --dart-define=DART_DEFINE_APP_ENV=release \
# --flavor=production \
# --obfuscate \
# --split-debug-info="$WORKING_DIRECTORY/build/app/outputs/symbols/"

xcrun altool \
 --upload-app \
 --type ios \
 -f "$WORKING_DIRECTORY/build/ios/ipa/app_client.ipa" \
 -p @keychain:AppleID

# 如何生成 AppleID？
# 前往 https://appleid.apple.com 登陆后生成APP专用密码，然后执行下面的命令
#xcrun altool --store-password-in-keychain-item "AppleID" -u your_email -p "your_password"