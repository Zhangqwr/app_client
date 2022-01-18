#!/usr/bin/env zsh
# 升级flutter sdk 后执行该脚本
set -e
rm -rf ./ios
rm -rf ./android
flutter create .
flutter clean
flutter pub get
flutter pub upgrade
