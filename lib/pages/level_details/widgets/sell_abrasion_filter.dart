import 'package:flutter/material.dart';

class SellAbrasionFilter extends StatefulWidget {
  const SellAbrasionFilter({Key? key, this.onChanged}) : super(key: key);

  final ValueChanged<int?>? onChanged;

  @override
  _SellAbrasionFilterState createState() => _SellAbrasionFilterState();
}

class _SellAbrasionFilterState extends State<SellAbrasionFilter> {
  // 崭新出厂
  var zanxinchuchang = [
    const DropdownMenuItem(
      value: 0,
      child: Text('不限'),
    ),
    const DropdownMenuItem(
      value: 1,
      child: Text('0.00~0.01'),
    ),
    const DropdownMenuItem(
      value: 2,
      child: Text('0.01~0.02'),
    ),
    const DropdownMenuItem(
      value: 3,
      child: Text('0.02~0.03'),
    ),
    const DropdownMenuItem(
      value: 4,
      child: Text('0.03~0.04'),
    ),
    const DropdownMenuItem(
      value: 5,
      child: Text('0.04~0.07'),
    ),
    const DropdownMenuItem(
      value: 6,
      child: Text('自定义磨损区间'),
    )
  ];

  // 略有磨损
  var lueyoumoshun = [
    const DropdownMenuItem(
      value: 0,
      child: Text('不限'),
    ),
    const DropdownMenuItem(
      value: 1,
      child: Text('0.07~0.08'),
    ),
    const DropdownMenuItem(
      value: 2,
      child: Text('0.08~0.09'),
    ),
    const DropdownMenuItem(
      value: 3,
      child: Text('0.09~0.10'),
    ),
    const DropdownMenuItem(
      value: 4,
      child: Text('0.10~0.11'),
    ),
    const DropdownMenuItem(
      value: 5,
      child: Text('0.11~0.15'),
    ),
    const DropdownMenuItem(
      value: 6,
      child: Text('自定义磨损区间'),
    )
  ];

  // 久经沙场
  var jiujinshachang = [
    const DropdownMenuItem(
      value: 0,
      child: Text('不限'),
    ),
    const DropdownMenuItem(
      value: 1,
      child: Text('0.15~0.18'),
    ),
    const DropdownMenuItem(
      value: 2,
      child: Text('0.18~0.21'),
    ),
    const DropdownMenuItem(
      value: 3,
      child: Text('0.21~0.24'),
    ),
    const DropdownMenuItem(
      value: 4,
      child: Text('0.24~0.27'),
    ),
    const DropdownMenuItem(
      value: 5,
      child: Text('0.27~0.38'),
    ),
    const DropdownMenuItem(
      value: 6,
      child: Text('自定义磨损区间'),
    )
  ];

  // 磨损不堪
  var moshuanbukan = [
    const DropdownMenuItem(
      value: 0,
      child: Text('不限'),
    ),
    const DropdownMenuItem(
      value: 1,
      child: Text('0.38~0.39'),
    ),
    const DropdownMenuItem(
      value: 2,
      child: Text('0.39~0.40'),
    ),
    const DropdownMenuItem(
      value: 3,
      child: Text('0.40~0.41'),
    ),
    const DropdownMenuItem(
      value: 4,
      child: Text('0.41~0.42'),
    ),
    const DropdownMenuItem(
      value: 5,
      child: Text('0.42~0.45'),
    ),
    const DropdownMenuItem(
      value: 6,
      child: Text('自定义磨损区间'),
    )
  ];

  // 战痕累累
  var zhanhenleulei = [
    const DropdownMenuItem(
      value: 0,
      child: Text('不限'),
    ),
    const DropdownMenuItem(
      value: 1,
      child: Text('0.45~0.50'),
    ),
    const DropdownMenuItem(
      value: 2,
      child: Text('0.50~0.63'),
    ),
    const DropdownMenuItem(
      value: 3,
      child: Text('0.63~0.76'),
    ),
    const DropdownMenuItem(
      value: 4,
      child: Text('0.76~0.90'),
    ),
    const DropdownMenuItem(
      value: 5,
      child: Text('0.90~1.00'),
    ),
    const DropdownMenuItem(
      value: 6,
      child: Text('自定义磨损区间'),
    )
  ];

  int? value = 0;
  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(covariant SellAbrasionFilter oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: ButtonTheme(
        alignedDropdown: true,
        child: DropdownButton<int>(
          isDense: true,
          alignment: AlignmentDirectional.center,
          style: const TextStyle(fontSize: 14, color: Color(0xFF666666)),
          value: value,
          items: zanxinchuchang,
          onChanged: (value) {
            setState(() {
              this.value = value;
            });
            if (widget.onChanged != null) {
              widget.onChanged!(value);
            }
          },
        ),
      ),
    );
  }
}
