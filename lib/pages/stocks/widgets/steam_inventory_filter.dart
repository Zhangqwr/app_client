import 'package:cs2go_app/generated/l10n.dart';
import 'package:flutter/material.dart';

class SteamInventoryFilter extends StatefulWidget {
  const SteamInventoryFilter(
      {Key? key, required this.initValue, this.onChanged})
      : super(key: key);

  final int initValue;
  final ValueChanged<int?>? onChanged;

  @override
  _SteamInventoryFilterState createState() => _SteamInventoryFilterState();
}

class _SteamInventoryFilterState extends State<SteamInventoryFilter> {
  int? value;
  @override
  void initState() {
    value = widget.initValue;
    super.initState();
  }

  @override
  void didUpdateWidget(covariant SteamInventoryFilter oldWidget) {
    value = widget.initValue;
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
            // DropdownMenuItem(
            //   value: 1,
            //   child: Text('最新上架'),
            // ),
            DropdownMenuItem(
              value: 2,
              child: Text(S.of(context).filterSortPriceAscending),
            ),
            DropdownMenuItem(
              value: 3,
              child: Text(S.of(context).filterSortPriceDescending),
            ),
            // DropdownMenuItem(
            //   value: 4,
            //   child: Text('磨损升序'),
            // ),
            // DropdownMenuItem(
            //   value: 5,
            //   child: Text('磨损降序'),
            // ),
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
