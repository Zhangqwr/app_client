import 'package:cs2go_app/pages/stocks/price_strategy/price_strategy.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';

class LowestPriceStrategy implements PriceStrategy {
  @override
  double resolvePrice(ModifyPriceStockDate data) {
    return data.dqfPrice * 0.7;
  }
}
