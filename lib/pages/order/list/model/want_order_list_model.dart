import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:openapi/openapi.dart';

class WantOrderListModel extends ViewStateRefreshListModel<Wanted> {
  final int? status;

  /// 搜索关键字
  String? keyword;

  WantOrderListModel({this.status});
  @override
  Future<List<Wanted>> loadData({int pageNum = 1}) async {
    // final api = getOpenapi().getWantedApi();
    // Response<PageWanted> resp =
    //     await api.wantedMine(page: pageNum, status: status);
    // if (resp.statusCode == 200 && resp.data!.code == 0) {
    //   return resp.data!.items.asList();
    // }
    await Future.delayed(Duration(seconds: 1));
    return [
      Wanted((i) {
        i
          ..wantedId = "100"
          ..fee = 100
          ..accountId = 0
          ..payType = 0
          ..itemId = 0
          ..status = 1
          ..totalNum = 0
          ..finishNum = 0
          ..remainNum = 0
          ..unitPrice = 0
          ..id = 100
          ..itemName = "ak47"
          ..itemIcon =
              "-9a81dlWLwJ2UUGcVs_nsVtzdOEdtWwKGZZLQHTxDZ7I56KU0Zwwo4NUX4oFJZEHLbXH5ApeO4YmlhxYQknCRvCo04DEVlxkKgposr-kLAtl7PDdTjlH_9mkgL-OlvD4NoTSmXlD58F0hNbM8Ij8nVn680E_ZDvwdo-Re1RtYA3W_gLrk-rngMC8upTJmHFmsiErs3jfnxe11wYMMLJe6xiBeg"
          ..createTime = DateTime.now()
          ..modifyTime = DateTime.now()
          ..amount = 100;
      }),
      Wanted((i) {
        i
          ..wantedId = "100"
          ..fee = 100
          ..accountId = 0
          ..payType = 0
          ..itemId = 0
          ..status = 1
          ..totalNum = 0
          ..finishNum = 0
          ..remainNum = 0
          ..unitPrice = 0
          ..id = 100
          ..itemName = "ak47"
          ..itemIcon =
              "-9a81dlWLwJ2UUGcVs_nsVtzdOEdtWwKGZZLQHTxDZ7I56KU0Zwwo4NUX4oFJZEHLbXH5ApeO4YmlhxYQknCRvCo04DEVlxkKgposr-kLAtl7PDdTjlH_9mkgL-OlvD4NoTSmXlD58F0hNbM8Ij8nVn680E_ZDvwdo-Re1RtYA3W_gLrk-rngMC8upTJmHFmsiErs3jfnxe11wYMMLJe6xiBeg"
          ..createTime = DateTime.now()
          ..modifyTime = DateTime.now()
          ..amount = 100;
      }),
    ];
  }
}
