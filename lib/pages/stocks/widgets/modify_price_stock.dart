import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/cupertino.dart';

abstract class ModifyPriceStockDate {
  /// 封面
  String get cover;

  /// 名称
  String get name;
}

/// 用于显示修改价格的饰品
class ModifyPriceStock extends StatelessWidget {
  final ModifyPriceStockDate data;
  const ModifyPriceStock({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Row(
            children: [
              AspectRatio(
                aspectRatio: 16.0 / 9.0,
                child: Container(
                  child: NetImage(
                    fit: BoxFit.cover,
                    url: data.cover,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  children: [Text(data.name)],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
