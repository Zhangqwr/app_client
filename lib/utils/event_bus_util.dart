import 'dart:async';
import 'package:cs2go_app/pages/app_main/app_main.dart';
import 'package:event_bus/event_bus.dart';

/// event_bus 工具类

/*
使用方法
1、每一个通知类型，对应一个数据类型，如果是新的通知，需要创建对应的数据结构
2、创建监听
late final StreamSubscription<ExampleEvent> exampleStream;
在 initState里
exampleStream = eventBusUtil.on((event) {
      print(event.key);
  });
3、发送消息
eventBusUtil.emit(ExampleEvent('key'));
4、在添加监听的页面dispose方法里移除监听
exampleStream.cancel(); // 可以使用EventBusUtil中的方法，但是会有警告提示
 */

EventBus eventBus = EventBus();

typedef EventCallBack<T> = void Function(T event);

class EventBusUtil {
  static EventBusUtil get instance => _getInstance();
  static EventBusUtil? _instance;

  static EventBusUtil _getInstance() {
    _instance ??= EventBusUtil();
    return _instance!;
  }

  /// 开启订阅
  StreamSubscription<T> on<T>(EventCallBack<T> callback) {
    StreamSubscription<T> loginSubscription = eventBus.on<T>().listen((event) {
      callback(event);
    });
    return loginSubscription;
  }

  /// 发送消息
  void emit(event) {
    eventBus.fire(event);
  }

  /// 移除对应的steam
  void off(StreamSubscription<dynamic> steam) {
    steam.cancel();
  }
}

EventBusUtil eventBusUtil = EventBusUtil.instance;

/// 可以被监听的数据类型

// 示例消息对象
class ExampleEvent {
  String key;

  ExampleEvent(this.key);
}

// 切换首页TabBar选中Item
class ChangeTabBarSelectedItem {
  final TabBarItemType itemType;

  ChangeTabBarSelectedItem(this.itemType);
}

// 应用重启的通知
class ResetApp {
  ResetApp();
}

// 发布求购返回到详情页，刷新求购列表
class RefreshWantList {
  RefreshWantList();
}

// 发布求购正在求购列表，刷新列表
class RefreshWantHaveInHandList {
  RefreshWantHaveInHandList();
}