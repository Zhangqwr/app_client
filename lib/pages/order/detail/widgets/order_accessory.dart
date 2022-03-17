import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

class OrderAccessory extends StatelessWidget {
  static double height = 62;

  const OrderAccessory({Key? key, required this.order}) : super(key: key);

  final Order order;

  @override
  Widget build(BuildContext context) {
    final stickers = order.itemSnap?.stickerJson?.asList() ?? [];
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.gap15,
      ),
      child: Column(
        children: [
          SizedBox(
            height: OrderAccessory.height,
            child: Row(
              children: [
                AccessoryImage(
                  url: SteamUtils.buildImage(
                      withToken: order.iconUrlLarge ?? order.iconUrl ?? ''),
                  aspectRatio: 93 / 62,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(
                  width: Dimens.gap15,
                ),
                Expanded(
                    child: Text(
                  order.marketHashName ?? order.marketName ?? '',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ))
              ],
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            children: [
              Flexible(
                child: AccessoryAbrasion(
                  value: (order.exteriorValue ?? 0).toDouble(),
                  enableText: true,
                ),
              ),
              Flexible(
                child: Container(),
              ),
              if (stickers.isNotEmpty)
                AccessorySticker(
                  urls: stickers,
                )
            ],
          )
        ],
      ),
    );
  }
}
