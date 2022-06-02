#!/usr/bin/env zsh
set -e

MODE=$1
if [ -z "$MODE" ]; then
    MODE="debug"
fi

echo "archiving use mode: $MODE"

#工作目录，工程根目录
WORKING_DIRECTORY=$(pwd)
# 打包文件根目录
OUTPUT_DIRECTORY="$WORKING_DIRECTORY/build/ios"
#xcode工作空间
WORKSPACE_FILE="$WORKING_DIRECTORY/ios/Runner.xcworkspace"
#生成的打包文件
ARCHIVE_FILE="$OUTPUT_DIRECTORY/Runner"
#ipa的生成路径
IPA_DIRECTORY="$OUTPUT_DIRECTORY/ipa"
# 导出ipa的配置
EXPORT_OPTIONS_FILE="$WORKING_DIRECTORY/scripts/supports/ExportOptions.plist"

rm -rf "$OUTPUT_DIRECTORY"

#flutter build ios --release
#flutter build ios --release --dart-define=DART_DEFINE_APP_ENV=preRelease
flutter build ios --release --dart-define=DART_DEFINE_APP_ENV="$MODE"

xcodebuild -verbose \
 -workspace "$WORKSPACE_FILE" \
 -scheme Runner archive \
 -sdk iphoneos \
 -configuration Release \
 -archivePath "$ARCHIVE_FILE"
xcodebuild -exportArchive \
 -archivePath "$ARCHIVE_FILE.xcarchive" \
 -exportPath "$IPA_DIRECTORY" \
 -exportOptionsPlist "$EXPORT_OPTIONS_FILE"

echo "🎉 打包成功! file:"
echo "$IPA_DIRECTORY/app_client.ipa"