import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/model/accessory_sticker_data_mock.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:flutter/cupertino.dart';

abstract class DeliverItemData {
  String get createTime;
  String get cover;
  String get name;
  double get price;
}

class DeliverItemDataMock implements DeliverItemData {
  @override
  String get cover =>
      'https://statics01.vs-n.cn/csgo/itemIcons/2021071910111416943776827707392.png';

  @override
  String get createTime => '2020-2-3';

  @override
  String get name => 'Ak那个47Ak那个47Ak那个47Ak那个47';

  @override
  double get price => 3.88;
}

class DeliverItem extends StatelessWidget {
  const DeliverItem({Key? key, required this.data}) : super(key: key);

  final DeliverItemData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.createTime,
                style: TextStyle(
                  fontSize: 13,
                  color: Colours.ADColor("#666666"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Row(
                  children: [
                    // 物品图
                    Container(
                      decoration: new BoxDecoration(
                        borderRadius: new BorderRadius.all(Radius.circular(6)),
                        image: new DecorationImage(
                          image: new ExactAssetImage(Assets.images.itemBg.path),
                          fit: BoxFit.fill,
                        ),
                      ),
                      height: 72,
                      width: 110,
                      alignment: Alignment.center,
                      child: NetImage(
                        height: 87,
                        url: SteamUtils.buildImage(
                          withToken: data.cover.toString(),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        height: 60,
                        margin: EdgeInsets.only(left: 7),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              data.name,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colours.ADColor("#14191E"),
                              ),
                            ),
                            Text(
                              '￥' + data.price.toString(),
                              style: TextStyle(
                                fontSize: 13,
                                color: Colours.ADColor("#FFBB34"),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Counter(
                            times: 10,
                            onFinished: () {
                              print('\'${data.name}\'倒计时结束');
                            },
                          ),
                          Text(
                            '等待您发货',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colours.ADColor("#666666"),
                            ),
                          ),
                          YellowButtonWidget(
                            text: '立即发货',
                            width: 30,
                            height: 30,
                            onPressed: () {},
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
        Row(
          children: [
            SizedBox(
              width: Dimens.gap_dp15,
            ),
            Flexible(
              flex: 3,
              child: AccessoryAbrasion(
                value: 0.3,
                enableText: true,
              ),
            ),
            Flexible(flex: 2, child: Container()),
            AccessorySticker(
              urls: [
                AccessoryStickerDataMock(),
                AccessoryStickerDataMock(),
              ],
            ),
            SizedBox(
              width: Dimens.gap_dp15,
            ),
          ],
        )
      ],
    );
  }
}
