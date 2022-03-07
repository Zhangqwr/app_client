import 'dart:async';

import 'package:cs2go_app/constants/constant.dart';
import 'package:sp_util/sp_util.dart';

typedef OnTimerTickCallback = void Function(int millisUntilFinished);

///验证码倒计时
class TimerUtils {
  static Timer? _timer;

  static int seconds = 59;

  static OnTimerTickCallback? _onTimerTickCallback;

  /// start countdown Timer.
  /// 启动倒计时Timer.
  static void startCountDown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      seconds--;
      SpUtil.putInt(Constant.timer, seconds);
      _doCallback(seconds);
      // 结束
      if (seconds <= 0) {
        SpUtil.putInt(Constant.timer, 0);
        timer.cancel();
        _timer = null;
        seconds = 59;
      }
    });
  }

  static void _doCallback(int time) {
    if (_onTimerTickCallback != null) {
      _onTimerTickCallback!(time);
    }
  }

  /// set timer callback.
  static void setOnTimerTickCallback(OnTimerTickCallback callback) {
    _onTimerTickCallback = callback;
  }

  /// 重设倒计时总时间.
  static void updateTotalTime(int totalTime) {
    _timer?.cancel();
    seconds = totalTime;
    startCountDown();
  }

  static void finishTimer() {
    _timer?.cancel();
    _timer = null;
    seconds = 59;
    SpUtil.putInt(Constant.timer, 0);
  }
}
