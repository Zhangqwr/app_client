import 'dart:async';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/extensions/string.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';

import '../../../generated/l10n.dart';
import '../../../models/view_model/user_model.dart';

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
  const CountValue({
    Key? key,
    required this.data,
    this.enableCount = true,
  }) : super(key: key);

  final BehaviorSubject<CountValueData> data;
  final bool enableCount;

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
    var user = Provider.of<UserModel>(context);
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 13, color: Color(0xFF666666)),
        children: [
          if (widget.enableCount) ...[
            TextSpan(text: S.current.pieceNumber),
            TextSpan(
              text: widget.data.value.count.toString(),
              style:
                  const TextStyle(fontSize: 16, color: AppColors.primaryYellow),
            ),
            const TextSpan(text: '  '),
          ],
          TextSpan(text: S.current.estimatePrice),
          TextSpan(
            text:
                ' ${widget.data.value.value.toStringAsFixed(2).insertSymbolAtStart('', user.currency() )}',
            style:
                const TextStyle(fontSize: 16, color: AppColors.primaryYellow),
          ),
        ],
      ),
    );
  }
}
