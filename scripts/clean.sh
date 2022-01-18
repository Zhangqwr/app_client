#!/usr/bin/env zsh
# 工程清理并重新构建
# ⚠️该命令应该支持在工程根目录运行

set -e

## 移除并重新创建多端工程
rm -rf ./ios
rm -rf ./android
flutter create .

# 更改多端工程配置
./scripts/init-ios.sh
./scripts/init-android.sh

## 更新flutter相关
flutter clean
flutter pub get
flutter pub upgrade
