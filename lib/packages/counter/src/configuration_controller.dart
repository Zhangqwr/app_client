import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cs2go_app/packages/counter/counter.dart';
import 'package:flutter/cupertino.dart';
import 'package:path_provider/path_provider.dart';
import 'package:system_boot_time/system_boot_time.dart';

const file = "counter-persist.json";

class ConfigurationController with WidgetsBindingObserver {
  final _items = <String, Configuration>{};
  final _completion = Completer<void>();

  ConfigurationController() {
    WidgetsBinding.instance.addObserver(this);
  }

  Future<File> _file() async {
    String dir = (await getApplicationSupportDirectory()).path;
    return File("$dir/$file");
  }

  Future<void> ready() {
    return _completion.future;
  }

  /// 将配置存储的文件中
  _store() async {
    try {
      final file = await _file();
      final string = jsonEncode(this);
      await file.writeAsString(string);
    } catch (e) {
      print("store failed with error: $e");
    }
  }

  /// 从文件中读取配置
  _restore() async {
    try {
      final file = await _file();
      final string = await file.readAsString();
      final json = jsonDecode(string) as Map<String, dynamic>;
      final startTime = await SystemBootTime().second();
      for (var element in json.keys) {
        /// 已经有了，忽略
        if (get(element) != null) {
          continue;
        }
        final value = json[element] as Map<String, dynamic>;
        final config = Configuration.fromJSON(value);

        /// 该配置的启动时间大于了当前的启动时间，说明重启了手机，这样的配置丢弃
        if (!config.startBeforeTime(startTime)) {
          continue;
        }
        set(config, byKey: element);
      }
    } catch (e) {
      print("restore failed with error: $e");
    } finally {
      _completion.complete();
    }
  }

  Configuration? get(String key) {
    return _items[key];
  }

  set(Configuration configuration, {required String byKey}) {
    _items[byKey] = configuration;
    _store();
  }

  remove(String key) {
    _items.remove(key);
    _store();
  }

  toJson() {
    return _items;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final states = [
      AppLifecycleState.inactive,
      AppLifecycleState.paused,
    ];
    if (states.contains(state)) {
      _store();
    }
  }
}

ConfigurationController controller = ConfigurationController().._restore();
