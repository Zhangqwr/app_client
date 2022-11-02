class QueryItem {
  final String name;
  final String value;
  DateTime? expired;

  QueryItem._internal(this.name, this.value, {this.expired});

  QueryItem(this.name, this.value, {this.expired});

  save() {}

  @override
  String toString() {
    return "${name}=${value}, expired=x";
  }
}
