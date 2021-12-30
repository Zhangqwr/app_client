import 'package:app_client/models/view_model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:app_client/constants/colors.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

class Market extends StatefulWidget {
  Market({Key? key, this.params}) : super(key: key);
  final params;

  @override
  _MarketState createState() => _MarketState();
}

class _MarketState extends State<Market> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    // _userModel = Provider.of<UserModel>(context);
    return Consumer<UserModel>(builder: (context, model, child) {
      return Scaffold(
        backgroundColor: AppColors.appBackground,
        key: scaffoldKey,
        appBar: AppBar(
          backgroundColor: AppColors.appBackground,
          title: Text("饰品交易"),
          centerTitle: true,
          leading: GestureDetector(
            child: Container(
              padding: EdgeInsets.all(4),
              child: ClipOval(
                child: FadeInImage(
                  fit: BoxFit.cover,
                  placeholder: AssetImage("asset/images/tab/my_fill.png"),
                  image: NetworkImage(model.avatar),
                ),
              ),
            ),
            onTap: () {
              print("点击头像");
            },
          ),
          actions: <Widget>[
            MsgIconWithBadge(),
            IconButton(
                icon: new Icon(Icons.search), tooltip: '搜索', onPressed: () {})
          ],
        ),
        body: SafeArea(
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [TopSearchBarWidget()],
            ),
          ),
        ),
      );
    });
  }
}

/*
未读消息按钮
 */
class MsgIconWithBadge extends StatelessWidget {
  int counter = 8;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
          child: Stack(
        children: <Widget>[
          IconButton(
              icon: Icon(
                Icons.business_center,
                color: Color(0xFF3a3737),
              ),
              onPressed: () {}),
          counter != 0
              ? Positioned(
                  right: 11,
                  top: 11,
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    constraints: BoxConstraints(
                      minWidth: 14,
                      minHeight: 14,
                    ),
                    child: Text(
                      '$counter',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : Container()
        ],
      )),
    );
  }
}

/*
顶部搜索栏
 */
class TopSearchBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            Expanded(
                child: Container(
              alignment: Alignment.center,
              width: double.infinity,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
              padding:
                  EdgeInsets.only(left: 10, right: 30, top: 10, bottom: 10),
              child: Row(
                children: <Widget>[
                  Icon(
                    Icons.search,
                    color: Colors.red,
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Text(
                    "请输入饰品名称",
                    style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF3a3a3b),
                        fontWeight: FontWeight.w400),
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            )),
            SizedBox(
              width: 10,
            ),
            ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              child: Image(
                width: 30,
                height: 30,
                fit: BoxFit.cover,
                image: NetworkImage(
                    'https://lupic.cdn.bcebos.com/20210629/1629172_14.jpg'),
              ),
            )
          ],
        ),
      ),
      onTap: () {
        print('触发搜索按钮');
      },
    );
  }
}
