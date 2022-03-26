/// 操作类Exception提示
class OperationException implements Exception {
  bool needSteamLogin;
  String msg;

  OperationException({this.needSteamLogin = false, required this.msg});
}
