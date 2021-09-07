import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:app_client/constants/pair.dart';
import 'package:app_client/gen/assets.gen.dart';

class Item extends StatelessWidget {
  const Item({
    Key? key,
    this.onTap,
    required this.title,
    required this.images,
  }) : super(key: key);

  final GestureTapCallback? onTap;
  final String title;
  final String images;

  @override
  Widget build(BuildContext context) {
    Widget child = Row(
      textDirection: TextDirection.ltr,
      children: [
        FadeInImage.assetNetwork(
          placeholder: Assets.images.homeIconDefaultBusinessAvatar.path,
          fit: BoxFit.contain,
          image: images,
          width: 55,
          height: 55,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Text(
            title,
            style: Style.white14,
          ),
        ),
      ],
    );

    /// 分隔线
    child = Container(
      padding: const EdgeInsets.fromLTRB(0, 15.0, 0, 15.0),
      constraints: const BoxConstraints(
        maxHeight: double.infinity,
        minHeight: 50.0,
      ),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          bottom: Divider.createBorderSide(context,
              width: 0.6, color: Colours.dividingLine),
        ),
      ),
      child: child,
    );

    return InkWell(
      onTap: onTap,
      child: child,
    );
  }
}
