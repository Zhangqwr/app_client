import 'package:cs2go_app/packages/counter/counter.dart';

class ConfigurationController {
  final _items = <String, Configuration>{};
  Configuration? get(String key) {
    return _items[key];
  }

  set(Configuration configuration, {required String byKey}) {
    _items[byKey] = configuration;
  }

  remove(String key) {
    _items.remove(key);
  }
}

ConfigurationController controller = ConfigurationController();
