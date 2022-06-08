#!/usr/bin/env zsh

# ⚠️该命令应该支持在工程根目录运行

echo "executing $0"

# 复制配置文件
cp ./ios/project.pbxproj.dev ./ios/Runner.xcodeproj/project.pbxproj

# Podfile
## 支持的最小版本号
MINI_VERSION="11.0"
## 搜索的文件名
PODFILE_NAME="Podfile"
## 替换标志 platform :ios, '11.0'
SEARCH_PATTERN="^.*platform :ios, '.*'$"
## 替换目标
REPLACEMENT="platform :ios, '$MINI_VERSION'"

## .backup是对操作文件的备份
find ./ios -name "$PODFILE_NAME" -exec sed -i ".backup" "s/$SEARCH_PATTERN/$REPLACEMENT/" {} +

echo "finished  $0"
