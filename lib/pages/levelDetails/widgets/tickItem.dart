import 'package:built_collection/src/list.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/qualityColor.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

List<SteamInventory> _list = [];
typedef TickItemCallback = Function(List<int> value);

class TickItem extends StatefulWidget {
  TickItem({Key? key, required this.tickItemData, required this.callBack})
      : super(key: key);
  final SteamInventory tickItemData;

  final TickItemCallback callBack;

  @override
  State<TickItem> createState() => _TickItemState();
}

class _TickItemState extends State<TickItem> {
  bool _selected = false;

  ListBuilder<int> l = ListBuilder<int>([]);

  @override
  void dispose() {
    _list = [];
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        border: Border.all(
          color: _selected ? const Color(0xFFFFBB34) : Colors.transparent,
          width: 1,
        ),
        boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 2)],
        color: AppColors.appBarTextColor,
        borderRadius: const BorderRadius.all(Radius.circular(9.0)),
      ),
      child: InkWell(
        onTap: () {
          setState(() {
            _selected = !_selected;
            if (_selected) {
              _list.add(widget.tickItemData);
            } else {
              _list.remove(widget.tickItemData);
            }
            List<int> l = [];
            _list.forEach(
              (value) => {
                l.add(value.assetId ?? 0),
              },
            );
            widget.callBack(l);
          });
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.center,
              children: <Widget>[
                Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                    image: DecorationImage(
                      image: ExactAssetImage(Assets.images.itemBg.path),
                      fit: BoxFit.fill,
                    ),
                  ),
                  height: 110,
                  alignment: Alignment.center,
                  child: NetImage(
                    height: 100,
                    url: SteamUtils.buildImage(
                        withToken: widget.tickItemData.iconUrl ??
                            widget.tickItemData.iconUrl ??
                            ''),
                  ),
                ),
                // 外观
                Positioned(
                  left: 4,
                  bottom: 5,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.qualityColor,
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 5, right: 5, top: 1, bottom: 2),
                      child: Text(
                        widget.tickItemData.exterior.toString(),
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.appBarTextColor,
                        ),
                      ),
                    ),
                  ),
                ),
                categoryState(widget.tickItemData),
                // 品质
                Positioned(
                  top: 0,
                  right: 0,
                  child: IconFont(
                    IconNames.icon_quality,
                    size: 13,
                    color: quantityColor(widget.tickItemData.appId ?? 0,
                        widget.tickItemData.rarity ?? ''),
                  ),
                )
              ],
            ),
            Container(
              padding: const EdgeInsets.only(left: 7, right: 7, top: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Flexible(
                                flex: 1,
                                child: AccessoryAbrasion(
                                  value: 0.3,
                                  enableText: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.only(top: 6, bottom: 5),
                    child: Text(
                      widget.tickItemData.name.toString(),
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.only(top: 1, bottom: 7, right: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Text(
                              '￥',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.titleFontWeightBold,
                              ),
                            ),
                            Text(
                              widget.tickItemData.referencePrice.toString(),
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.left,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        _selected
                            ? IconFont(
                                IconNames.icon_select,
                                size: 10,
                                color: '#FFBB34',
                              )
                            : const Text('')
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 判断物品类别
  Widget categoryState(item) {
    Widget content;
    if (item.quality == 'StatTrak™' || item.quality == '★ StatTrak™') {
      content = Positioned(
        top: 6,
        left: 6,
        child: Container(
          child: Image.asset(
            Assets.images.home.st.path,
            height: 21,
          ),
        ),
      );
    } else if (item.quality == '纪念品') {
      content = Positioned(
        top: 6,
        left: 6,
        child: Container(
          child: Image.asset(
            Assets.images.home.keepsake.path,
            height: 21,
          ),
        ),
      );
    } else {
      content = const Text('');
    }
    return content;
  }
}
