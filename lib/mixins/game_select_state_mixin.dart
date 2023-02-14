import 'package:cs2go_app/provider/game_select.dart';
import 'package:flutter/cupertino.dart';

mixin GameSelectStateMixin<T extends StatefulWidget> on State<T> {
  void gameSelectedCallBack() {
    reloadDataByGameSelected();
  }

  @override
  void initState() {
    defaultGameSelectStore.addListener(gameSelectedCallBack);
    super.initState();
  }

  @override
  void dispose() {
    defaultGameSelectStore.removeListener(gameSelectedCallBack);
    super.dispose();
  }

  /// 响应游戏选择的刷新方法，需要重写
  reloadDataByGameSelected() {}
}
