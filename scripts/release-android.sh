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

BUILD="debug"
case $MODE in
  "release")
  BUILD="release"
    ;;
esac

echo "running env => build: $BUILD, DART_DEFINE_APP_ENV: $MODE, flavor: $FLAVOR"
#flutter build apk --$BUILD --flavor $FLAVOR --dart-define=DART_DEFINE_APP_ENV="$MODE"
flutter build appbundle --dart-define=DART_DEFINE_APP_ENV=release
flutter build appbundle --flavor production --dart-define=DART_DEFINE_APP_ENV=release
