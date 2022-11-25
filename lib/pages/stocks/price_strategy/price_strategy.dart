import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';

abstract class PriceStrategy {
  double resolvePrice(ModifyPriceStockDate data);
}
