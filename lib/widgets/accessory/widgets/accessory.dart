import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';
import 'package:cs2go_app/pages/stocks/widgets/steam_stock.dart';
import 'package:cs2go_app/widgets/accessory/model/steam_stock_mock.dart';
import 'package:flutter/material.dart';

/// 饰品相关的各个小组件
mixin AccessoryBuilder {
  /// 磨损度描述
  buildAbrasionText({required String text}) {
    return Text(
      text,
      style: TextStyle(fontSize: 8, color: AppColors.disabledBtnText),
    );
  }

  /// 名称
  buildNameText({required String text}) {
    return Text(
      text,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: Color(0xFF14191E),
        fontSize: 12.0,
        height: 2.0,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  /// 粗体价格
  buildBoldPriceText({required String text}) {
    return Text(
      text,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: Color(0xFF14191E),
        fontSize: 14.0,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class AccessoryWidgetsPage extends StatelessWidget with AccessoryBuilder {
  const AccessoryWidgetsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.disabledBtnText,
      appBar: AppBar(
        title: Text('饰品卡片小组件'),
      ),
      body: ListView(
        padding: EdgeInsets.all(15),
        children: [
          SteamStock(
            data: SteamStockMock(),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Flexible(
                child: SteamStock(
                  data: SteamStockMock(),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Flexible(
                child: SteamStock(
                  data: SteamStockMock(),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          ModifyPriceStock(
            data: SteamStockMock(),
          ),
        ],
      ),
    );
  }
}
