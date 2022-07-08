#!/usr/bin/env zsh
set -e

MODE=$1
if [ -z "$MODE" ]; then
    MODE="debug"
fi


#工作目录，工程根目录
WORKING_DIRECTORY=$(pwd)
# 打包文件根目录
OUTPUT_DIRECTORY="$WORKING_DIRECTORY/build/app/outputs"
#xcode工作空间
WORKSPACE_FILE="$WORKING_DIRECTORY/ios/Runner.xcworkspace"
#生成的打包文件
ARCHIVE_FILE="$OUTPUT_DIRECTORY/Runner"
#ipa的生成路径
IPA_DIRECTORY="$OUTPUT_DIRECTORY/ipa"
# 导出ipa的配置
EXPORT_OPTIONS_FILE="$WORKING_DIRECTORY/scripts/supports/ExportOptions.plist"

rm -rf "$OUTPUT_DIRECTORY"

FLAVOR="develop"
case $MODE in
  "preRelease")
  FLAVOR="staging"
    ;;
  "release")
  FLAVOR="production"
    ;;
esac

XCONFIGURATION="Release-develop"
case $MODE in
  "preRelease")
  XCONFIGURATION="Release-staging"
    ;;
  "release")
  XCONFIGURATION="Release-production"
    ;;
esac


echo "running env =》 DART_DEFINE_APP_ENV: $MODE, configuration: $XCONFIGURATION, scheme: $FLAVOR"

# ios 打包固定使用 release编译flutter，避免无法debug的包无法打开
flutter build ios --release --dart-define=DART_DEFINE_APP_ENV="$MODE" --flavor $FLAVOR

xcodebuild -verbose \
 -workspace "$WORKSPACE_FILE" \
 -scheme $FLAVOR archive \
 -sdk iphoneos \
 -configuration $XCONFIGURATION \
 -archivePath "$ARCHIVE_FILE"
xcodebuild -exportArchive \
 -archivePath "$ARCHIVE_FILE.xcarchive" \
 -exportPath "$IPA_DIRECTORY" \
 -exportOptionsPlist "$EXPORT_OPTIONS_FILE"

echo "🎉 打包成功! file:"
echo "$IPA_DIRECTORY/app_client.ipa"