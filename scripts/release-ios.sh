#!/usr/bin/env zsh

# iOS打包命名

set -e

#工作目录，工程根目录
WORKING_DIRECTORY=`pwd`
# iOS打包文件根目录
OUTPUT_DIRECTORY="$WORKING_DIRECTORY/build/ios"
#xcode工作空间
WORKSPACE="$WORKING_DIRECTORY/ios/Runner.xcworkspace"
#生成的打包文件
ARCHIVE="$OUTPUT_DIRECTORY/Runner"
#ipa的生成路径
IPA="$OUTPUT_DIRECTORY/ipa"
# 导出ipa的配置
EXPORT_OPTIONS="$WORKING_DIRECTORY/scripts/supports/ExportOptions.plist"

rm -rf "$OUTPUT_DIRECTORY"

#flutter build ios --release

xcodebuild -verbose \
 -workspace "$WORKSPACE" \
 -scheme Runner archive \
 -sdk iphoneos \
 -configuration Release \
 -archivePath "$ARCHIVE"
xcodebuild -exportArchive \
 -archivePath "$ARCHIVE.xcarchive" \
 -exportPath "$IPA" \
 -exportOptionsPlist "$EXPORT_OPTIONS"

echo "🎉 打包成功！打开此目录查看文件: $OUTPUT_DIRECTORY"