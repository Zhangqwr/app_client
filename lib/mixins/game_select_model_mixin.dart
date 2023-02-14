// abstract class State<T extends StatefulWidget> with Diagnosticable {
import 'package:cs2go_app/provider/game_select.dart';
import 'package:flutter/material.dart';

mixin GameSelectModelMixin on ChangeNotifier {
  void gameSelectedCallBack() {
    reloadDataByGameSelected();
  }

  /// 需要在初始化时手动调用
  void addGameSelectedListener() {
    defaultGameSelectStore.addListener(gameSelectedCallBack);
  }

  @override
  void dispose() {
    defaultGameSelectStore.removeListener(gameSelectedCallBack);
    super.dispose();
  }

  /// 响应游戏选择的刷新方法，需要重写
  reloadDataByGameSelected() {}
}
