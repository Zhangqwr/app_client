import 'package:cs2go_app/provider/game_select.dart';
import 'package:flutter/widgets.dart';

mixin GameStoreMixin<T extends StatefulWidget> on State<T> {
  onGameChanged() {}

  @override
  void initState() {
    super.initState();
    defaultGameSelectStore.addListener(onGameChanged);
  }

  @override
  void dispose() {
    defaultGameSelectStore.removeListener(onGameChanged);
    super.dispose();
  }
}
