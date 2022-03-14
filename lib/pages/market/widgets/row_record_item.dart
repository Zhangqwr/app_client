import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/market/model/record_list_item.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';

/*
饰品单行视图
*/
class RowRecordItem extends StatelessWidget {
  final RecordListItem? item;
  final int? index;

  const RowRecordItem({Key? key, this.item, this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildItem(context);
  }

  Widget _buildItem(BuildContext context) {
    Widget widget = GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          toastInfo("点击${item!.getStatusText()}");
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.divider))),
          child: Stack(
            children: [
              Column(
                children: <Widget>[
                  Container(
                      alignment: Alignment.centerLeft,
                      child: Text(item!.createTime!)),
                  SizedBox(
                      height: 100,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 1,
                            child: AspectRatio(
                              aspectRatio: 2,
                              child: NetImage(
                                url: item!.itemIcon,
                              ),
                            ),
                          ),
                          Expanded(
                              flex: 3,
                              child: Container(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                          flex: 2,
                                          child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text(item!.itemName!),
                                          )),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: Text("¥${item!.unitPrice}",
                                                style: const TextStyle(
                                                    color:
                                                        Colors.orangeAccent))),
                                      ),
                                    ],
                                  ))),
                          Expanded(
                              flex: 1,
                              child: Container(
                                  alignment: Alignment.center,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                          flex: 1,
                                          child: Container(
                                              alignment: Alignment.bottomCenter,
                                              child: Text(item!.getStatusText(),
                                                  style: TextStyle(
                                                      color: item!
                                                          .getStatusColor())))),
                                      Expanded(
                                          flex: 1,
                                          child: Container(
                                              alignment: Alignment.topCenter,
                                              child: Text(
                                                  "${item!.finishNum}/${item!.totalNum}")))
                                    ],
                                  )))
                        ],
                      )),
                ],
              ),
            ],
          ),
        ));
    return widget;
  }
}
