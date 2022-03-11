class Datum {
  Datum({required this.date, required this.close});

  final DateTime date;
  final double close;

  Datum.fromJson(json)
      : date = DateTime.parse(json['date'].toString()),
        close = double.parse(json['close'].toString());
}
