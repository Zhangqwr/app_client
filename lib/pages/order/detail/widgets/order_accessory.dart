import 'dart:convert';

import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/model/accessory_sticker_data_imp.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

class OrderAccessory extends StatelessWidget {
  static double height = 62;

  const OrderAccessory({Key? key, required this.data}) : super(key: key);

  final OrderSnap data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Dimens.gap_dp15,
      ),
      child: Column(
        children: [
          Container(
            height: OrderAccessory.height,
            child: Row(
              children: [
                AccessoryImage(
                  url: SteamUtils.buildImage(
                      withToken: data.iconUrlLarge ?? data.iconUrl ?? ''),
                  aspectRatio: 93 / 62,
                ),
                SizedBox(
                  width: Dimens.gap_dp15,
                ),
                Expanded(
                    child: Text(
                  data.marketHashName ?? data.marketName ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ))
              ],
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Row(
            children: [
              Flexible(
                child: AccessoryAbrasion(
                  value: (data.exteriorValue ?? 0).toDouble(),
                  enableText: true,
                ),
              ),
              Flexible(
                child: Container(),
              ),
              AccessorySticker(
                  urls: getAccessoryStickerDataImpList(
                      json.decode(data.sticker ?? '')))
            ],
          )
        ],
      ),
    );
  }
}
