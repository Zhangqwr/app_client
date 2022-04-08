import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/pages/order/order_type.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class QuotationAssistantItem extends StatefulWidget {
  const QuotationAssistantItem({Key? key, required this.item})
      : super(key: key);
  final Order item;

  @override
  _QuotationAssistantItemState createState() => _QuotationAssistantItemState();
}

class _QuotationAssistantItemState extends State<QuotationAssistantItem> {
  Order get item => widget.item;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: AppColors.colorFFF,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      getTypeDescription(),
                      style: const TextStyle(
                          color: AppColors.color333,
                          fontSize: 13,
                          fontWeight: fontWeightMedium),
                    ),
                    Expanded(
                      child: Text(
                        item.createTime.toString(),
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                            color: AppColors.color666, fontSize: 10),
                      ),
                    )
                  ],
                ),
                Gaps.vGap5,
                Row(
                  children: [
                    Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 对方加入Steam时间
                            const Text(
                              '',
                              style: TextStyle(
                                  color: AppColors.color666,
                                  fontSize: 11),
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Gaps.vGap5,
                            RichText(
                                text: TextSpan(
                                    style: TextStyle(
                                        color: AppColors.fromHex('#7F7F8E'),
                                        fontSize: 11),
                                    children: const [
                                  TextSpan(text: '发货'),
                                  TextSpan(
                                      text: ' 1 ',
                                      style: TextStyle(
                                          color: AppColors.primaryYellow,
                                          fontSize: 11)),
                                  TextSpan(text: '件'),
                                  TextSpan(text: ' 卖家已发送报价')
                                ]))
                          ]),
                    ),
                    BtnCustomWidget(
                      title: '点击处理',
                      padding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 12),
                      onPressed: () {},
                    ),
                  ],
                )
              ],
            )
            /*
          child: Row(
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    getTypeDescription(),
                    style: TextStyle(
                        color: AppColors.fromHex('#14151A'),
                        fontSize: 12.5,
                        fontWeight: fontWeightMedium),
                  ),
                  Text(
                    '对方加入Steam时间：写死',
                    style: TextStyle(
                        color: AppColors.fromHex('#7F7F8E'), fontSize: 11),
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                  ),
                  RichText(
                      text: TextSpan(
                          style: TextStyle(
                              color: AppColors.fromHex('#7F7F8E'),
                              fontSize: 11),
                          children: const [
                        TextSpan(text: '发货'),
                        TextSpan(
                            text: ' 1 ',
                            style: TextStyle(
                                color: AppColors.primaryYellow, fontSize: 11)),
                        TextSpan(text: '件'),
                        TextSpan(text: ' 卖家已发送报价')
                      ]))
                ],
              )),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(
                    child: Text(
                      item.createTime.toString(),
                      style: TextStyle(
                          color: AppColors.fromHex('#C7C7D7'), fontSize: 10),
                    ),
                    height: 30,
                  ),
                  GestureDetector(
                      onTap: () {
                        Log.d(999);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          // border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(2),
                          color: AppColors.primaryYellow,
                          // color: Colors.red
                        ),
                        child: Text(
                          "点击处理",
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: AppColors.fromHex("#181723")),
                        ),
                      ))
                ],
              )
            ],
          ),
          */
            ),
      ],
    );
  }

  /// 订单类型的文字描述
  String getTypeDescription() {
    OrderType? typeEnum = OrderTypeExtension.getByNum(item.type);
    if (typeEnum == null) {
      return "未知类型";
    }
    switch (typeEnum) {
      case OrderType.market:
        return '出售报价';
      case OrderType.want:
        return '求购报价';
    }
  }
}
