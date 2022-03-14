import 'package:flutter/material.dart';

class SellStyleFilter extends StatefulWidget {
  const SellStyleFilter({Key? key, this.onChanged}) : super(key: key);

  final ValueChanged<int?>? onChanged;

  @override
  _SellStyleFilterState createState() => _SellStyleFilterState();
}

class _SellStyleFilterState extends State<SellStyleFilter> {
  int? value;
  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(covariant SellStyleFilter oldWidget) {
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
          items: const [
            DropdownMenuItem(
              value: 0,
              child: Text('默认排序'),
            ),
            DropdownMenuItem(
              value: 1,
              child: Text('最新上架'),
            ),
            DropdownMenuItem(
              value: 2,
              child: Text('价格升序'),
            ),
            DropdownMenuItem(
              value: 3,
              child: Text('价格降序'),
            ),
            DropdownMenuItem(
              value: 4,
              child: Text('磨损升序'),
            ),
            DropdownMenuItem(
              value: 5,
              child: Text('磨损降序'),
            ),
          ],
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
