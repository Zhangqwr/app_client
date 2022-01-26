extension Convenient on String {
  /// split & map
  List<T> splitMap<T>(Pattern pattern,
      {T Function(String)? onMatch, T Function(String)? onNonMatch}) {
    List<T> ret = [];
    this.splitMapJoin(pattern, onMatch: (m) {
      if (onMatch != null) {
        ret.add(onMatch('${m[0]}'));
      }
      return '';
      // return '${m[0]}';
    }, onNonMatch: (n) {
      if (onNonMatch != null) {
        ret.add(onNonMatch(n));
      }
      return '';
      // return n;
    });
    return ret;
  }
}
