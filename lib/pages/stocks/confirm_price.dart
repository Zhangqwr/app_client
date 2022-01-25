import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';

class ConfirmPricePage extends StatelessWidget with AppbarBuilder {
  final List<ModifyPriceStockDate> items;
  const ConfirmPricePage({Key? key, required this.items}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: buildAppbarTitle('饰品上架'),
        actions: [
          buildAppbarTextAction(title: '一键定价', action: () {}),
        ],
      ),
      body: ListView.separated(
        itemBuilder: (BuildContext context, int index) {
          // return ModifyPriceStock(data: items[index]);
          final data = items[index];
          return Container(
            color: Colors.white,
            padding: EdgeInsets.all(Dimens.gap_dp15),
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 120,
                      child: AspectRatio(
                        aspectRatio: 16.0 / 9.0,
                        child: NetImage(
                          fit: BoxFit.cover,
                          url: data.coverData.cover,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(items[index].name),
                          Text('参考价：20.0'),
                        ],
                      ),
                    )
                  ],
                ),
                TextField(
                  style: TextStyle(backgroundColor: Colors.redAccent),
                ),
              ],
            ),
          );
        },
        itemCount: items.length,
        separatorBuilder: (BuildContext context, int index) {
          return Divider(
            height: 1,
          );
        },
      ),
    );
  }
}
