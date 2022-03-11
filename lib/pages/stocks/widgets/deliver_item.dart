import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_abrasion.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_sticker.dart';
import 'package:cs2go_app/widgets/counter.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';

import '../../../widgets/toast.dart';
import '../../order/order_status_enum.dart';

class DeliverItem extends StatelessWidget {
  const DeliverItem({Key? key, required this.data}) : super(key: key);

  final Order data;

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
                data.createTime.toLocal().toString(),
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.fromHex("#666666"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Row(
                  children: [
                    // 物品图
                    Container(
                      decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(6)),
                        image: DecorationImage(
                          image: ExactAssetImage(Assets.images.itemBg.path),
                          fit: BoxFit.fill,
                        ),
                      ),
                      height: 72,
                      width: 110,
                      alignment: Alignment.center,
                      child: NetImage(
                        height: 87,
                        url: SteamUtils.buildImage2(
                          withToken: data.itemIcon,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        height: 60,
                        margin: const EdgeInsets.only(left: 7),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              data.itemName ?? "",
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.fromHex("#14191E"),
                              ),
                            ),
                            Text(
                              '￥' + data.amount.toString(),
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.fromHex("#FFBB34"),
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
                              Flog('\'${data.name}\'倒计时结束');
                            },
                          ),
                          Text(
                            '等待您发货',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.fromHex("#666666"),
                            ),
                          ),
                          YellowButtonWidget(
                            width: 30,
                            height: 30,
                            text: OrderUtils.getSuggestOperation(
                                data.orderStatus),
                            onPressed: () {
                              if (OrderUtils.checkIfNeedsPay(
                                  data.orderStatus)) {
                                _payOrder(data);
                              } else if (OrderUtils.checkIfNeedsDeliver(
                                  data.orderStatus)) {
                                _deliverOrder(data);
                              } else if (OrderUtils.checkIfNeedsReceive(
                                  data.orderStatus)) {
                                _receiveOrder(data);
                              } else {
                                toastInfo('该订单无需操作');
                              }
                            },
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
            const SizedBox(
              width: Dimens.gap15,
            ),
            const Flexible(
              flex: 3,
              child: AccessoryAbrasion(
                value: 0.3,
                enableText: true,
              ),
            ),
            Flexible(flex: 2, child: Container()),
            const AccessorySticker(
              urls: [],
            ),
            const SizedBox(
              width: Dimens.gap15,
            ),
          ],
        )
      ],
    );
  }

  /// 未支付的需要支付
  _payOrder(Order data) {
    toastInfo('立即支付');
  }

  /// 代发货的需要发货
  _deliverOrder(Order data) {
    toastInfo('立即发货');
  }

  /// 待收货的需要收货
  _receiveOrder(Order data) {
    toastInfo('立即收货');
  }
}
