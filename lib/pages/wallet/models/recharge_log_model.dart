import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';

class RechargeLogModel extends ViewStateRefreshListModel<int> {
  @override
  Future<List<int>> loadData({int pageNum = 1}) async {
    return List.filled(100, 0);
  }
}
