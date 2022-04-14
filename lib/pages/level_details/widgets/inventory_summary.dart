import 'dart:async';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:flutter/cupertino.dart';
import 'package:rxdart/rxdart.dart';

class InventorySummarySnap {
  final int total;
  final int selected;

  InventorySummarySnap({required this.total, required this.selected});

  InventorySummarySnap.zero()
      : total = 0,
        selected = 0;

  InventorySummarySnap copyWith({int? total, int? selected}) {
    return InventorySummarySnap(
        total: total ?? this.total, selected: selected ?? this.selected);
  }

  @override
  String toString() {
    return '$selected/$total';
  }
}

class InventorySummary extends StatefulWidget {
  const InventorySummary({Key? key, required this.stream}) : super(key: key);

  final BehaviorSubject<InventorySummarySnap> stream;

  @override
  State<InventorySummary> createState() => _InventorySummaryState();
}

class _InventorySummaryState extends State<InventorySummary> {
  StreamSubscription<InventorySummarySnap>? _subscription;

  @override
  void initState() {
    super.initState();
    widget.stream.listen((event) {
      if (!mounted) {
        return;
      }

      setState(() {});
    });
  }

  @override
  void dispose() {
    super.dispose();
    _subscription?.cancel();
    _subscription = null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      alignment: Alignment.centerLeft,
      child: RichText(
        text: TextSpan(
          text: S.current.myInventory,
          style: const TextStyle(
            color: AppColors.color000,
            fontSize: 15,
            fontWeight: fontWeightBold,
          ),
          children: [
            TextSpan(
              text: '(${widget.stream.value})',
              style: const TextStyle(
                color: AppColors.darkerText,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
