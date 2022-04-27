import 'package:cs2go_app/pages/stocks/model/steam_inventory_picker_model.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';

class SteamInventoryPickerModelHooks {
  /// 触发刷新之前的回调
  ViewStateRefreshListModelHook? beforeRefresh;

  /// 刷新完成后的回调
  ViewStateRefreshListModelHook? afterRefresh;

  /// 触发加载更多之前的回调
  ViewStateRefreshListModelHook? beforeLoadMore;

  /// 刷新完成后的回调
  ViewStateRefreshListModelHook? afterLoadMore;

  retainHooks(SteamInventoryPickerModel model) {
    beforeRefresh = model.beforeRefresh;
    afterRefresh = model.afterRefresh;
    beforeLoadMore = model.beforeLoadMore;
    afterLoadMore = model.afterLoadMore;
  }
}
