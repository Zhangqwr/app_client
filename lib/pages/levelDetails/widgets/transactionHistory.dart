import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';
import 'package:intl/intl.dart';

class transactionHistory extends StatefulWidget {
  transactionHistory({Key? key, required this.itemId}) : super(key: key);
  final int itemId;

  @override
  _transactionHistoryState createState() => _transactionHistoryState();
}

Future<PageOrder?> fetchTransactionHistoryList(itemId) async {
  final api = getOpenapi().getOrderApi();
  Response<PageOrder> resp = await api.orderLog(itemId: itemId);
  if (resp.statusCode == 200 && resp.data!.code == 0) {
    return resp.data;
  }
  return null;
}

class _transactionHistoryState extends State<transactionHistory> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder(
        future: fetchTransactionHistoryList(widget.itemId),
        builder: (BuildContext context, AsyncSnapshot<PageOrder?> snapshot) {
          if (snapshot.connectionState == ConnectionState.none ||
              snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryYellow,
              ),
            );
          } else {
            if (snapshot.hasError) {
              return Center(
                child: Text('页面初始化错误'),
              );
            } else {
              return buildBody(context, snapshot.data);
            }
          }
        },
      ),
    );
  }

  Widget buildBody(BuildContext context, PageOrder? summery) {
    if (summery!.items.length <= 0) {
      return Center(
        child: Text('暂无数据'),
      );
    } else {
      return ListView.builder(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(10.0),
        reverse: false,
        primary: true,
        shrinkWrap: true,
        itemCount: summery.items.length,
        cacheExtent: 30.0,
        physics: new ClampingScrollPhysics(),
        itemBuilder: (context, i) => new Container(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Row(
                    children: [
                      Container(
                        decoration: new BoxDecoration(
                          borderRadius:
                              new BorderRadius.all(Radius.circular(6)),
                          image: new DecorationImage(
                            image:
                                new ExactAssetImage(Assets.images.itemBg.path),
                            fit: BoxFit.fill,
                          ),
                        ),
                        height: 74,
                        width: 103,
                        alignment: Alignment.center,
                        child: NetImage(
                          height: 60,
                          url: SteamUtils.buildImage(
                            withToken: summery.items[i].itemIcon.toString(),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Text(
                                '￥' + summery.items[i].amount.toString(),
                                style: TextStyle(
                                  color: Color(0xFFFFBB34),
                                  fontSize: 17,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Text(
                          '出售',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Text(
                        formatTime(summery.items[i].createTime),
                        // summery.items[i].createTime.toString(),
                        style: TextStyle(
                          color: Color(0xFF999999),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  )
                ],
              ),
              // 分割线
              Divider(height: 26, thickness: 0.4),
            ],
          ),
        ),
      );
    }
  }

  // 格式化时间
  formatTime(time) {
    String dateOBDCommand = time.toString();
    DateTime date = DateTime.parse(dateOBDCommand);
    var result = DateFormat('yyyy-MM-dd H:m:s').format(date);
    return result;
  }
}
