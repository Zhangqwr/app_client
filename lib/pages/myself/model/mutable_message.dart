import 'package:openapi/openapi.dart';

class MutableMessage {
  final MessagePush base;

  bool? _isRead;
  bool get isRead => _isRead ?? base.isRead ?? false;
  set isRead(bool read) {
    _isRead = read;
  }

  MutableMessage(this.base);
}
