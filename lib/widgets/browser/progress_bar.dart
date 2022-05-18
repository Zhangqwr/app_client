import 'dart:async';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:flutter/material.dart';

class ProgressBar extends StatefulWidget {
  const ProgressBar({
    Key? key,
    required this.progress,
    this.hiddenWhenFinished = true,
  }) : super(key: key);

  final Stream<int> progress;

  final bool hiddenWhenFinished;

  @override
  State<ProgressBar> createState() => _ProgressBarState();
}

class _ProgressBarState extends State<ProgressBar> {
  StreamSubscription<int>? _subscription;
  double _value = 0;

  @override
  void initState() {
    super.initState();
    _subscription = widget.progress.listen((event) {
      setState(() {
        Log.d('progress $event');
        _value = event / 100;
      });
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.hiddenWhenFinished && _value >= 1) {
      return const SizedBox.shrink();
    }
    return LinearProgressIndicator(
      value: _value,
      minHeight: 1,
      backgroundColor: Colors.transparent,
      color: AppColors.primaryYellow,
    );
  }
}
