# this script used in xcode

if [[ $UPLOAD_SYMBOL_TO_FIREBASE = 0 ]]; then
  echo "UPLOAD_SYMBOL_TO_FIREBASE DISABLED."
  exit 0;
fi
GOOGLE_SERVICE_INFO_FILE=${PROJECT_DIR}/Runner/Firebase/"$FIREBASE_CONFIG_FILENAME".json
echo "read GOOGLE_APP_ID from file: $GOOGLE_SERVICE_INFO_FILE"
#GOOGLE_SERVICE_INFO_FILE=/Users/stormyang/Code/topgamers/cs2go-app/ios/Runner/Firebase/firebase_app_id_file_dev.json
# 读取符合规律的一行，然后替换
KEY_VALUE=$(grep -e '\"GOOGLE_APP_ID\": \".*\"' "$GOOGLE_SERVICE_INFO_FILE" | sed  's/[," ]//g' | sed 's/:/=/')
declare $KEY_VALUE
if [[ -z $GOOGLE_APP_ID  ]];
then
  echo "❗️ NO GOOGLE_APP_ID, stop uploading symbols!"
  exit 0;
else
  echo "upload symbols using GOOGLE_APP_ID: $GOOGLE_APP_ID";
fi

if "$PODS_ROOT"/FirebaseCrashlytics/upload-symbols --build-phase --validate -ai "$GOOGLE_APP_ID" ; then
  echo "validate success.";
else
  echo "validate failed.";
  exit 0;
fi
if "$PODS_ROOT"/FirebaseCrashlytics/upload-symbols --build-phase -ai "$GOOGLE_APP_ID" ; then
  echo "upload success.";
else
  echo "upload failed.";
  exit 0;
fi
