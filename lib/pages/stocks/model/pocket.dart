class Pocket<T> {
  /// 底层数组
  final List<T> _items = [];

  /// 添加一个条目
  add(T item) {
    _items.add(item);
  }

  /// 添加多个条目
  addAll(Iterable<T> items) {
    _items.addAll(items);
  }

  /// 移除一个条目
  remove(T item) {
    _items.remove(item);
  }

  /// 移除所有符合条件的条目
  removeWhere(bool Function(T element) test) {
    _items.removeWhere(test);
  }

  /// 移除所有条目
  removeAll() {
    _items.clear();
  }

  /// 重置条目
  reset({List<T>? items}) {
    removeAll();
    if (items != null) {
      _items.addAll(items);
    }
  }

  /// 判断是否包含一个条目
  bool include(T item) {
    return _items.contains(item);
  }

  /// 判断是否不为空
  bool get isNotEmpty => _items.isNotEmpty;

  /// 判断是否为空
  bool get isEmpty => _items.isEmpty;

  /// 获取条目数量
  int get count => _items.length;

  /// items
  List<T> get items => List<T>.from(_items);
}
