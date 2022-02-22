import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class ShopState extends StatefulWidget {
  const ShopState({Key? key, required this.initValue}) : super(key: key);

  final bool initValue;

  @override
  _ShopStateState createState() => _ShopStateState();
}

class _ShopStateState extends State<ShopState> {
  late bool _value;
  @override
  void initState() {
    _value = widget.initValue;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 48,
        padding: EdgeInsets.symmetric(vertical: Dimens.gap_dp10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image(
              image: AssetImage(_value
                  ? Assets.images.switcherOpen.path
                  : Assets.images.switcherClose.path),
              width: 20,
              height: 10,
            ),
            Spacer(),
            Text(
              _value ? '在线' : '离线',
              style: TextStyle(
                fontSize: 9,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
