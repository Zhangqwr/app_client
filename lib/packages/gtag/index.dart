// https://developers.google.com/tag-platform/gtagjs
import 'package:js/js.dart';

@JS('gtag')
external void _gtag(String type, String name, Map<String, dynamic>? data);
//
// void config(String id) {
//   _gtag("config", id, null);
// }

void logLogin(Map<String, dynamic>? data) {
  _gtag("event", "login", data);
  _logConversion();
}

void logRegister(Map<String, dynamic>? data) {
  _gtag("event", "register", data);
  // _logConversion();
}

// <!-- Event snippet for 注册 (12) conversion page -->
// <script>
//   gtag('event', 'conversion', {'send_to': 'AW-11011323209/Hn6jCKzR4IAYEMnqzYIp'});
// </script>
void _logConversion() {
  _gtag("event", 'conversion',
      {'send_to': 'AW-11011323209/Hn6jCKzR4IAYEMnqzYIp'});
}
