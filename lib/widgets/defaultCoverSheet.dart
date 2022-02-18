import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class DefaultCoverSheet extends StatefulWidget {
  DefaultCoverSheet({Key? key, required this.images, required this.height})
      : super(key: key);

  final String images;

  double height = 87;

  @override
  State<DefaultCoverSheet> createState() => _DefaultCoverSheetState();
}

class _DefaultCoverSheetState extends State<DefaultCoverSheet> {
  @override
  Widget build(BuildContext context) {
    if (widget.images != 'null' && widget.images != '') {
      return Image.network(
        "https://steamcommunity-a.akamaihd.net/economy/image/" +
            widget.images.toString(),
        height: widget.height,
      );
    } else {
      return Image.asset(
        Assets.images.home.catalogue.path,
        width: 45,
        height: 45,
      );
    }
  }
}
