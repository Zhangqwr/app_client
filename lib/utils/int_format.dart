extension Format on int {
  /// 格式化 - 03:30:00
  String get counterFormatted {
    int hours = this ~/ 3600;
    int minutes = ((this - hours * 3600) ~/ 60);
    int seconds = this - hours * 3600 - minutes * 60;
    return '${hours}'.padLeft(2, '0') +
        ':' +
        '${minutes}'.padLeft(2, '0') +
        ':' +
        '${seconds}'.padLeft(2, '0');
  }
}
