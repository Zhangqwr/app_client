import 'package:cs2go_app/pages/app_main/my_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('PageSwitcher smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MyApp(
        routePath: "/private/page-switcher-test",
      ),
    );

    final finder = find.text("订单详情");
    expect(finder, findsOneWidget);
  });
}
