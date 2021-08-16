import 'package:guard/provider/view_state_refresh_list_model.dart';
import 'package:guard/repositorys/repository.dart';
import 'package:guard/utils/log_utils.dart';

import '../trade_offers_entity.dart';

class TradeOfferModel extends ViewStateRefreshListModel<TradeOffersData> {
  @override
  Future<List<TradeOffersData>> loadData({int pageNum = 0}) {
    Log.d(' TradeOfferModel loadData ');
    return Repository.tradeOfferList(pageNum);
  }
}
