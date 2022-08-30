import 'package:system_boot_time/system_boot_time.dart'
    if (dart.library.html) 'package:cs2go_app/packages/system_boot_time.dart';

class Configuration {
  /// 期望的倒计时秒数
  final int times;
  late final SystemBootTime _bootTime = SystemBootTime();

  Configuration({required this.times});

  /// 是否已经开始
  bool get started => _startTime != null;

  /// 开始计时的起点
  int? _startTime;
  Future<int> remaining() async {
    final now = await _bootTime.second();
    _startTime ??= now;
    return times - (now - _startTime!);
  }

  /// 判断起始时间是否在给定的时间之前
  bool startBeforeTime(int time) {
    if (_startTime == null) {
      return true;
    }
    return _startTime! < time;
  }

  Configuration.fromJSON(Map<String, dynamic> json)
      : times = json["times"] as int,
        _startTime = json["_startTime"] as int?;

  toJson() {
    return {"times": times, "_startTime": _startTime};
  }

  @override
  String toString() {
    return "Configuration(times: $times, _startTime: $_startTime)";
  }
}
