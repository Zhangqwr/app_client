import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/int_format.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

typedef CounterLabelBuilder = Widget Function(BuildContext context, int count);
typedef CounterLabelFinished = Function();

class Counter extends StatefulWidget {
  /// 默认的倒计时显示构造
  static Widget defaultBuilder(BuildContext context, int count) {
    return Text(
      count.counterFormatted,
      style: TextStyle(
        fontSize: 12,
        color: AppColors.fromHex("#666666"),
      ),
    );
  }

  const Counter({
    Key? key,
    required this.times,
    this.builder = Counter.defaultBuilder,
    this.onFinished,
    this.baseDate,
  }) : super(key: key);

  /// 倒计时的总时间(秒)
  final int times;

  /// builder
  final CounterLabelBuilder builder;

  /// 计时完成回调
  final CounterLabelFinished? onFinished;

  /// 基准时间值
  final DateTime? baseDate;

  @override
  _CounterState createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  Stream<int>? _ticker;

  _rebuildTicker() {
    if (widget.baseDate != null) {
      _ticker = Stream.periodic(
        const Duration(seconds: 1),
        (count) =>
            widget.times -
            (DateTime.now().millisecondsSinceEpoch / 1000 -
                    widget.baseDate!.millisecondsSinceEpoch / 1000)
                .toInt(),
      ).take(widget.times);
    } else {
      _ticker = Stream.periodic(
        const Duration(seconds: 1),
        (count) => widget.times - count - 1,
      ).take(widget.times);
    }
  }

  @override
  void initState() {
    super.initState();
    _rebuildTicker();
  }

  @override
  void didUpdateWidget(covariant Counter oldWidget) {
    if (oldWidget != widget) {
      _rebuildTicker();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _ticker,
      initialData: widget.times,
      builder: (BuildContext context, AsyncSnapshot<int> snapshot) {
        if (snapshot.hasData) {
          final count = snapshot.data!;
          if (count <= 0) {
            if (widget.onFinished != null) {
              widget.onFinished!();
            }
          }
          return widget.builder(context, count);
        }
        return const Text('--:--:--');
      },
    );
  }
}
