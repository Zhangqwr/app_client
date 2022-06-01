abstract class SteamInfoPageResult {}

class SteamInfoPageSuccessResult<T> extends SteamInfoPageResult {
  final T info;

  SteamInfoPageSuccessResult({required this.info});
}

class SteamInfoPageFailResult extends SteamInfoPageResult {
  final Object reason;

  SteamInfoPageFailResult({required this.reason});
}
