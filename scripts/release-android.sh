#!/usr/bin/env zsh
set -e

MODE=$1
if [ -z "$MODE" ]; then
    MODE="debug"
fi

FLAVOR="develop"
case $MODE in
  "preRelease")
  FLAVOR="staging"
    ;;
  "release")
  FLAVOR="production"
    ;;
esac

# 打包时始终使用release模式，具体参考 flutter build apk --help
# docs: https://docs.flutter.dev/testing/build-modes
BUILD="debug"
case $MODE in
  "debug")
  BUILD="release"
    ;;
  "preRelease")
  BUILD="release"
    ;;
  "release")
  BUILD="release"
    ;;
esac

echo "running env => build: $BUILD, DART_DEFINE_APP_ENV: $MODE, flavor: $FLAVOR"
flutter build appbundle --flavor $FLAVOR --dart-define=DART_DEFINE_APP_ENV="$MODE"
flutter build apk --$BUILD --flavor $FLAVOR --dart-define=DART_DEFINE_APP_ENV="$MODE"

