import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/cupertino.dart';
import 'package:openapi/openapi.dart';
import 'package:sp_util/sp_util.dart';

class UserModel extends ChangeNotifier {
  static const String followClass = 'followClass';

  Set<int> _items = Set<int>();

  bool isCollected(int itemId) {
    return _items.contains(itemId);
  }

  bool collect(int itemId) {
    return _items.contains(itemId);
  }

  UserModel() {
    List<int>? items = SpUtil.getObjList2( followClass, (v) =>  int.parse(v)  );
    if (items != null){
      _items.addAll( items );
    }
  }

  void clear(){
    _items = Set<int>();
    SpUtil.remove(followClass);

    notifyListeners();
  }

  void save(List<int>? items) {
    if (items != null){
      _items.addAll( items );
    }else{
      clear();
      return;
    }
    List<String> s = List.empty(growable: true);
    for (int i = 0; i < items.length; i++){
      s.add( items[i].toString() );
    }
    SpUtil.putStringList( followClass, s);
    notifyListeners();
  }


  void refresh() async {
    final instance = getOpenapi().getMarketApi();
    var ret = await instance.followClassList();
    if (ret.data != null && ret.data!.code == 0) {
      save(ret.data!.data!);
    }else{
      clear();
    }
  }

}
