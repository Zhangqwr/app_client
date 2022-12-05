typedef KeyValuePocketBuilder<Key extends Comparable<Key>, Value> = Value
    Function(Key key);
typedef KeyValuePocketTask<Key extends Comparable<Key>, Value> = Function(
    Key key, Value value);

class KeyValuePocket<Key extends Comparable<Key>, Value> {
  final KeyValuePocketBuilder<Key, Value> builder;

  KeyValuePocket({required this.builder});

  final Map<Key, Value> _items = {};

  /// 通过键获取值。获取不到时，使用builder进行构建
  Value getValue({required Key byKey}) {
    final value = _items[byKey];
    if (value != null) {
      return value;
    }
    final instance = builder(byKey);
    setValue(instance, forKey: byKey);
    return instance;
  }

  /// 通过多个键获取多个值。
  List<Value> getValues({List<Key>? byKeys}) {
    final keys = byKeys ?? _items.keys;
    return keys.map((e) => getValue(byKey: e)).toList(growable: false);
  }

  /// 设置一个键值对
  setValue(Value value, {required Key forKey}) {
    _items[forKey] = value;
  }

  /// 对每一个键值对执行task
  perform({required KeyValuePocketTask<Key, Value> task}) {
    _items.forEach((key, value) {
      task(key, value);
    });
  }
}
