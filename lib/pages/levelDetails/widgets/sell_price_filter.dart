import 'package:flutter/material.dart';

class SellPriceFilter extends StatefulWidget {
  const SellPriceFilter({Key? key, this.onChanged}) : super(key: key);

  final ValueChanged<int?>? onChanged;

  @override
  _SellPriceFilterState createState() => _SellPriceFilterState();
}

class _SellPriceFilterState extends State<SellPriceFilter> {
  int? value = 0;
  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(covariant SellPriceFilter oldWidget) {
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
