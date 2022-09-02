class SystemBootTime {
  Future<int> second() async {
    return Future.value(DateTime.now().millisecondsSinceEpoch ~/ 1000);
  }
}
