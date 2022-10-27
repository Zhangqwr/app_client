import 'package:appsflyer_sdk/appsflyer_sdk.dart';
import 'package:flutter/foundation.dart';

AppsflyerSdk? appsFlyer;
setupAppsFlyer() {
  AppsFlyerOptions appsFlyerOptions = AppsFlyerOptions(
    afDevKey: "tdLZMaj6LWgTjj4soEsj3S",
    appId: "1619734704",
    showDebug: kDebugMode,
    timeToWaitForATTUserAuthorization: 50, // for iOS 14.5
    appInviteOneLink: "5hQc", // Optional field
    disableAdvertisingIdentifier: false, // Optional field
    disableCollectASA: false,
  ); // Optional field

  appsFlyer = AppsflyerSdk(appsFlyerOptions);
  appsFlyer?.onDeepLinking((DeepLinkResult dp) {
    switch (dp.status) {
      case Status.FOUND:
        print(dp.deepLink?.toString());
        print("deep link value: ${dp.deepLink?.deepLinkValue}");
        break;
      case Status.NOT_FOUND:
        print("deep link not found");
        break;
      case Status.ERROR:
        print("deep link error: ${dp.error}");
        break;
      case Status.PARSE_ERROR:
        print("deep link status parsing error");
        break;
    }
  });
  appsFlyer?.initSdk(
    registerConversionDataCallback: true,
    registerOnAppOpenAttributionCallback: false,
    registerOnDeepLinkingCallback: true,
  );
}
