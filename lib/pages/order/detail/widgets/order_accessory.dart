import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

class OrderAccessory extends StatelessWidget {
  static double height = 62;

  const OrderAccessory({Key? key, required this.data}) : super(key: key);

  final Order data;

  @override
  Widget build(BuildContext context) {
    final stickers = data.itemSnap == null
        ? List<SteamInventorySticker>.empty()
        : data.itemSnap!.stickerJson!.asList();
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
                      withToken: data.iconUrlLarge ?? data.iconUrl ?? ''),
                  aspectRatio: 93 / 62,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(
                  width: Dimens.gap15,
                ),
                Expanded(
                    child: Text(
                  data.marketHashName ?? data.marketName ?? '',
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
                  value: (data.exteriorValue ?? 0).toDouble(),
                  enableText: true,
                ),
              ),
              Flexible(
                child: Container(),
              ),
              if (stickers.isNotEmpty) AccessorySticker(urls: stickers)
            ],
          )
        ],
      ),
    );
  }
}
