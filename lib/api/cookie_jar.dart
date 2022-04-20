import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:path_provider/path_provider.dart';

class MyCookie {
  static PersistCookieJar? _cookieJar;
  static PersistCookieJar get cookieJar => _cookieJar!;

  static Future<void> initialize() async {
    if (_cookieJar != null) {
      return;
    }

    /// path
    Directory appDocDir = await getApplicationDocumentsDirectory();
    String path = appDocDir.path + '/.cookies/';

    /// jar
    _cookieJar = PersistCookieJar(storage: FileStorage(path));
    return;
  }
}
