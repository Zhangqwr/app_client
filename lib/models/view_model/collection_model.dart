import 'package:cs2go_app/api/api.dart';
import 'package:flutter/cupertino.dart';
import 'package:sp_util/sp_util.dart';
import 'package:flutter/material.dart';

class CollectionModel extends ChangeNotifier {
  static const String followClass = 'followClass';

  Set<int> _items = Set<int>();

  // 查看是否收藏
  bool collect(int itemId) {
    return _items.contains(itemId);
  }

  CollectionModel() {
    List<int>? items = SpUtil.getObjList2(followClass, (v) => int.parse(v));
    if (items != null) {
      _items.addAll(items);
    }
  }

  void clear() {
    _items = Set<int>();
    SpUtil.remove(followClass);

    notifyListeners();
  }

  // 保存全部
  void save_all(List<int> items) {
    List<String> s = List.empty(growable: true);
    for (int i = 0; i < items.length; i++) {
      s.add(items[i].toString());
    }
    SpUtil.putStringList(followClass, s);
    notifyListeners();
  }

  // 保存一个
  // void save(int items) {
  //   _items.addAll([items]);
  //   SpUtil.putStringList(followClass, _items.toList());
  //   notifyListeners();
  // }

  void refresh() async {
    final instance = getOpenapi().getMeApi();
    var ret = await instance.followMarketIdList();
    if (ret.data != null && ret.data!.code == 0) {
      save_all(ret.data!.data!.toList());
    } else {
      clear();
    }
  }
}
