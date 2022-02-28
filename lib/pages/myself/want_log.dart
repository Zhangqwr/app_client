import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:openapi/openapi.dart';

class WantLogModel extends ViewStateRefreshListModel<Wanted> {
  @override
  Future<List<Wanted>> loadData({int pageNum = 1}) async {
    // final api = getOpenapi().getWantedApi();
    // // final String status = status_example; // String | 不传为全部；wanting：正在求购；success: 求购成功；cancel: 求购终止；
    // Response<PageWanted> resp = await api.wantedLog(page:pageNum, size:pageSize);
    // if (resp.statusCode ==200 && resp.data!.code == 0){
    //   return resp.data!.items.asList();
    // }
    return [];
  }
}

class WantLogPage extends StatefulWidget {
  WantLogPage({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _WantLogPageState createState() => _WantLogPageState();
}

class _WantLogPageState extends State<WantLogPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    return Text('求购记录');
  }
}
