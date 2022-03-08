import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/numberController.dart';
import 'package:cs2go_app/widgets/pay_select.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:openapi/openapi.dart';

class Orderby extends StatefulWidget {
  final int? itemId;

  Orderby({Key? key, required this.itemId}) : super(key: key);

  @override
  _OrderbyState createState() => _OrderbyState();
}

class _OrderbyState extends State<Orderby> {
  SteamItem? detailItem;

  final _text = TextEditingController();
  StateSetter? _stateSetter;

  int _quantity = 1;

  Future<Wanted?> publishWanted(
      int pay_type, int quantity, int item_id, String unitPrice) async {
    final api = getOpenapi().getWantedApi();
    try {
      Response<PackWanted> resp = await api.publishWanted(
          wantedPublishParams: WantedPublishParams((b) => b
            ..payType = 0
            ..itemId = item_id
            ..quantity = quantity
            ..unitPrice = unitPrice));
      if (resp.statusCode == 200 && resp.data!.code == 0) {
        return resp.data!.data;
      }
      if (resp.data!.code == 21001) {
        toastInfo('当前账户可用余额不足');
        Navigator.pop(context);
      }
    } catch (e) {
      Flog(e);
      Navigator.pop(context);
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    _text.addListener(() {
      if (_stateSetter != null) {
        _stateSetter!(() {});
      }
    });
  }

  final api = getOpenapi().getMarketApi();

  fetchDetailData() async {
    final Response<PackSteamItem> res =
        await api.marketItemDetail(itemId: widget.itemId);
    if (res.statusCode == 200 && res.data!.code == 0) {
      final data = res.data!.data!;
      setState(() {
        detailItem = data;
      });
    }
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _initPageData() async {
    // 物品详情
    final api = getOpenapi().getMarketApi();
    final Response<PackSteamItem> res =
        await api.marketItemDetail(itemId: widget.itemId);
    if (res.statusCode == 200 && res.data!.code == 0) {
      final data = res.data!.data!;
      detailItem = data;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBarTextColor,
      appBar: AppBar(
        backgroundColor: AppColors.appBarTextColor,
        elevation: 0,
        title: Text('发起求购'),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: _initPageData(),
        builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
          if (snapshot.connectionState == ConnectionState.none ||
              snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryYellow,
              ),
            );
          } else {
            if (snapshot.hasError) {
              return Center(
                child: Text('页面初始化错误'),
              );
            } else {
              return buildBody();
            }
          }
        },
      ),
    );
  }

  Widget buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: Dimens.gap15,
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.gap15,
          ),
          height: 88,
          child: Row(
            children: [
              // 物品图
              Container(
                child: AccessoryImage(
                  url:
                      SteamUtils.buildImage(withToken: detailItem!.showIconUrl),
                  borderRadius: AccessoryImage.defaultBorderRadius,
                  aspectRatio: 113 / 74,
                ),
              ),
              const SizedBox(
                width: Dimens.gap10,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: Dimens.gap4,
                    ),
                    Text(
                      detailItem!.name.toString(),
                      maxLines: 100,
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: AppColors.titleFontWeightBold,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        const SizedBox(
          height: Dimens.gap15,
        ),

        // 最低售价 、 求购最高
        Container(
          margin: EdgeInsets.only(left: 15, right: 15, bottom: 10),
          padding: EdgeInsets.only(top: 5, bottom: 5),
          decoration: BoxDecoration(
            color: Color(0xFFF3F4F4),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Flex(
            direction: Axis.horizontal,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: '最低售价',
                        style: const TextStyle(
                          color: AppColors.grayText,
                          fontSize: 14.0,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: ' ¥${detailItem!.minSellPrice.toString()}',
                            style: const TextStyle(
                              color: AppColors.inputIconColor,
                              fontSize: 16.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 1,
                height: 15,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(0xFFE0E2E3)),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: '求购最高',
                        style: const TextStyle(
                          color: AppColors.grayText,
                          fontSize: 14.0,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: ' ¥${detailItem!.maxWantedPrice.toString()}',
                            style: const TextStyle(
                              color: AppColors.inputIconColor,
                              fontSize: 16.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // 分割线
        Divider(height: 17, thickness: 7, color: Color(0xFFF6F8F8)),
        Container(
          margin: const EdgeInsets.only(left: 15, right: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('求购单价'),
              Container(
                height: 28,
                margin: const EdgeInsets.only(top: 10),
                child: Row(
                  children: [
                    const Text(
                      '￥',
                      style: TextStyle(
                        color: AppColors.titleFontWeightBold,
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: TextField(
                          controller: _text,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                                RegExp('[0-9.,]+'))
                          ],
                          keyboardType: TextInputType.number,
                          autofocus: false,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              // 分割线
              Divider(height: 26, thickness: 0.7),
              Container(
                height: 28,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '求购数量',
                      style: TextStyle(
                        color: Color(0xFF666666),
                        fontSize: 15,
                      ),
                    ),
                    Row(
                      children: [
                        NumberControllerWidget(
                          numText: 1,
                          addValueChanged: (num) {
                            _quantity = num;
                          },
                          removeValueChanged: (num) {
                            _quantity = num;
                          },
                          updateValueChanged: (num) {
                            _quantity = num;
                          },
                        )
                      ],
                    )
                  ],
                ),
              ),
              // 分割线
              Divider(height: 26, thickness: 0.7),
              Container(
                margin: const EdgeInsets.only(top: 10),
                child: StatefulBuilder(
                  builder: (BuildContext context, StateSetter stateSetter) {
                    _stateSetter = stateSetter;
                    return YellowButtonWidget(
                      text: '支付',
                      width: double.infinity,
                      onPressed: _text.text.isEmpty
                          ? null
                          : () {
                              showMaterialModalBottomSheet(
                                context: context,
                                elevation: 400,
                                expand: false,
                                // backgroundColor: Colors.transparent,
                                builder: (context) => Container(
                                  height: 450,
                                  child: PaySelection(
                                    amount: "100",
                                    OnPay: (String payType) async {
                                      var ret = await publishWanted(
                                          0,
                                          _quantity,
                                          detailItem!.id,
                                          _text.text);
                                      if (ret != null && ret.status == 1) {
                                        // 购买成功
                                        Navigator.pop(context);
                                      } else if (ret != null &&
                                          ret.status == 0) {
                                        // 购买失败
                                        toastInfo('拉起微信付款');
                                      } else {
                                        Navigator.pop(context, false);
                                      }
                                    },
                                  ),
                                ),
                              );
                            },
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30, bottom: 10),
                child: Text(
                  '求购需知：',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.fromHex('#000000'),
                  ),
                ),
              ),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 13,
                    height: 2,
                    color: AppColors.fromHex('#000000'),
                  ),
                  children: [
                    TextSpan(
                      text: '1.卖家发起供应报价后，您（求购方）需要在12小时内接受报价，',
                    ),
                    TextSpan(
                      text: '否则扣除2%求购金额给卖家作为补偿。\n',
                      style: TextStyle(
                        color: AppColors.inputIconColor,
                      ),
                    ),
                    TextSpan(
                      text: '2.请不要修改和取消报价，将导致永久封禁求购功能。\n',
                    ),
                    TextSpan(
                      text: '3.请合理使用求购功能，避免频繁发起和取消求购。\n',
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
