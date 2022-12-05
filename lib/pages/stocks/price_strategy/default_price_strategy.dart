import 'package:cs2go_app/pages/stocks/price_strategy/price_strategy.dart';
import 'package:cs2go_app/pages/stocks/widgets/modify_price_stock.dart';

class DefaultPriceStrategy implements PriceStrategy {
  @override
  double resolvePrice(ModifyPriceStockDate data) {
    return data.dqfPrice;
  }
}
