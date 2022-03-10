import 'dart:async';

import 'package:common_utils/common_utils.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';

class CountValueData {
  /// 总数量
  final int count;

  /// 总价值
  final double value;

  CountValueData({required this.count, required this.value});
  CountValueData.empty()
      : count = 0,
        value = 0;
  CountValueData copyWith({int? count, double? value}) {
    return CountValueData(
        count: count ?? this.count, value: value ?? this.value);
  }
}

typedef CountValueBuilder = Widget Function(
    BuildContext context, CountValueData data);

class CountValue extends StatefulWidget {
  /// 默认的builder函数
  static Widget defaultBuilder(BuildContext context, CountValueData data) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 13, color: Color(0xFF666666)),
        children: [
          const TextSpan(text: '共 '),
          TextSpan(
            text: data.count.toString(),
            style:
                const TextStyle(fontSize: 13, color: AppColors.primaryYellow),
          ),
          const TextSpan(text: ' 件 '),
          const TextSpan(text: '总价'),
          TextSpan(
            text: ' ￥${NumUtil.getNumByValueDouble(data.value, 2)}',
            style:
                const TextStyle(fontSize: 13, color: AppColors.primaryYellow),
          ),
        ],
      ),
    );
  }

  const CountValue({
    Key? key,
    required this.data,
    this.builder = CountValue.defaultBuilder,
  }) : super(key: key);

  final BehaviorSubject<CountValueData> data;
  final CountValueBuilder builder;

  @override
  State<CountValue> createState() => _CountValueState();
}

class _CountValueState extends State<CountValue> {
  StreamSubscription<CountValueData>? _subscription;
  @override
  void initState() {
    super.initState();

    _subscription = widget.data.listen((value) {
      setState(() {});
    });
  }

  @override
  void dispose() {
    super.dispose();
    _subscription?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, widget.data.value);
  }
}
