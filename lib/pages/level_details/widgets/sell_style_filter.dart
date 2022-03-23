import 'package:cs2go_app/generated/l10n.dart';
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
          items: [
            DropdownMenuItem(
              value: 0,
              child: Text(S.of(context).filterSortDefault),
            ),
            DropdownMenuItem(
              value: 1,
              child: Text(S.of(context).filterSortLastedRelease),
            ),
            DropdownMenuItem(
              value: 2,
              child: Text(S.of(context).filterSortPriceAscending),
            ),
            DropdownMenuItem(
              value: 3,
              child: Text(S.of(context).filterSortPriceDescending),
            ),
            DropdownMenuItem(
              value: 4,
              child: Text(S.of(context).filterSortAbrasionAscending),
            ),
            DropdownMenuItem(
              value: 5,
              child: Text(S.of(context).filterSortAbrasionDescending),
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
