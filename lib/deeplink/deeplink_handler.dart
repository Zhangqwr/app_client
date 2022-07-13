import 'dart:async';

import 'package:cs2go_app/deeplink/deeplink_stream.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:flutter/cupertino.dart';

mixin DeepLinkHandler<T extends StatefulWidget> on State<T> {
  StreamSubscription<String?>? _streamSubscription;
  @override
  void initState() {
    super.initState();
    _streamSubscription = deepLinkSubject.listen((value) {
      _handleDeepLink(value);
    });
  }

  @override
  void dispose() {
    _streamSubscription?.cancel();
    super.dispose();
  }

  _handleDeepLink(String? link) {
    if (link == null) {
      return;
    }
    try {
      final uri = Uri.parse(link);
      if (uri.hasQuery) {
        String? jumpTo = uri.queryParameters['jumpTo'];
        if (jumpTo == null) {
          return;
        }
        jumpTo = Uri.decodeQueryComponent(jumpTo);
        PageSwitcher(context).switchByStringMessage(jumpTo);
      }
    } catch (e) {}
  }
}
