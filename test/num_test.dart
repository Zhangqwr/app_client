import 'package:cs2go_app/extensions/num.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('进位保留两位小数', () {
    expect(0.020.toStringAsCeilFixed(2), "0.02");

    expect(0.021.toStringAsCeilFixed(2), "0.03");

    expect(0.091.toStringAsCeilFixed(2), "0.10");
  });
}
