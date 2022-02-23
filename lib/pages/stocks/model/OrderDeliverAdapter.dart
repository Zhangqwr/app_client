import 'package:cs2go_app/pages/stocks/widgets/deliver_item.dart';
import 'package:openapi/openapi.dart';

class OrderDeliverAdapter implements DeliverItemData {
  final Order base;

  OrderDeliverAdapter(this.base);

  @override
  String get cover => base.itemIcon ?? '';

  @override
  String get createTime =>
      '${base.createTime.toLocal().year}-${base.createTime.toLocal().month}-${base.createTime.toLocal().day} ${base.createTime.toLocal().hour}:${base.createTime.toLocal().minute}';

  @override
  String get name => base.itemName ?? '';

  @override
  double get price => base.amount.toDouble();
}
