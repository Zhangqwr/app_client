import 'package:flutter/material.dart';
import 'package:app_client/constants/pair.dart';
import 'package:app_client/gen/assets.gen.dart';
import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/utils/log_utils.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';
import 'package:app_client/widgets/iconTextButton.dart';

class Myself extends StatefulWidget {
  Myself({Key? key}) : super(key: key);

  @override
  _MyselfState createState() => _MyselfState();
}

class _MyselfState extends State<Myself> {
  bool lockInBackground = true;
  bool notificationsEnabled = true;
  static Logger logger = Logger();

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);

    return Column(
      children: <Widget>[

        Container(height:40),

        ButtonBar(
          alignment:MainAxisAlignment.end,
          buttonPadding:const EdgeInsets.all(3.0),
          children: <Widget>[
            IconButton(
                onPressed: () {
                  NavigatorUtils.pushNamed(context, RouteName.myMessages);
                },
              icon: const Icon(Icons.refresh),
            ),
            IconButton(
              onPressed: () {
                NavigatorUtils.pushNamed(context, RouteName.myMessages);
              },
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),

      Flex(
    direction: Axis.horizontal,
    children: <Widget>[
      Container(
        width:80,
        height:80,
        color:Colors.transparent,
        child: new ClipRRect(
          borderRadius: BorderRadius.circular(40),//圆角度数
          child:Container(
            width:80,
            height:80,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: NetworkImage(model.user!.avatarUrl??""),
                  fit: BoxFit.cover
              ),
            ),
            child: MaterialButton(
              color: Colors.transparent, onPressed: () {

            },
            ),
    )
        ),
      ),
      Container( width:5 ),

      MaterialButton(
          onPressed: () { logger.i("MaterialButton"); },
          child:Text(model.showName),
      ),
    ]),

        ButtonBar(
          alignment:MainAxisAlignment.start,
          buttonPadding:const EdgeInsets.all(3.0),
          children: <Widget>[
            MaterialButton(
              onPressed: () {
                NavigatorUtils.pushNamed(context, RouteName.myWallet);
              },
              child:Column(
                  children: <Widget>[
                    Text(model.allBalance),
                    Text("我的钱包"),
            ]
              )
            ),
            MaterialButton(
                onPressed: () {
                  NavigatorUtils.pushNamed(context, RouteName.followMarket);
                },
                child:Column(
                    children: <Widget>[
                      Text("0"),
                      Text("关注单品"),
                    ]
                )
            ),
            MaterialButton(
                onPressed: () {
                  NavigatorUtils.pushNamed(context, RouteName.followClass);
                },
                child:Column(
                    children: <Widget>[
                      Text("0"),
                      Text("收藏品类"),
                    ]
                )
            ),
          ],
        ),

        Container(
          height:1,
          color: Colors.white,
        ),


        Container(
            height:20,
            width:double.infinity,
            child:Text("我的购买",textAlign:TextAlign.left,style:Style.block16)
        ),

        ButtonBar(
          alignment:MainAxisAlignment.start,
          buttonPadding:const EdgeInsets.all(3.0),
          children: <Widget>[
            IconTextButton(
              label: Text("等待付款"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.myBuyPay);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              label: Text("等待报价"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.myBuyOffer);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              label: Text("购买记录"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.myBuyLog);
              },
              icon: const Icon(Icons.refresh),
            )
          ],
        ),


        Container(
            height:20,
            width:double.infinity,
            child:Text("我的求购",textAlign:TextAlign.left,style:Style.block16)
        ),

        ButtonBar(
          alignment:MainAxisAlignment.start,
          buttonPadding:const EdgeInsets.all(3.0),
          children: <Widget>[
            IconTextButton(
              label: Text("饰品出售"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.mySells);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              label: Text("在售管理"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.mySelling);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("等待发货"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.mySellSending);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("出售记录"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.mySellLog);
              },
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),

        Container(
          height:20,
            width:double.infinity,
            child:Text("我的求购",textAlign:TextAlign.left,style:Style.block16)
        ),

        ButtonBar(
          alignment:MainAxisAlignment.start,
          buttonPadding:const EdgeInsets.all(3.0),
          children: <Widget>[
            IconTextButton(
              
              label: Text("等待收货"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.myWantRecv);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("正在求购"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.myWanting);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("求购记录"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.myWantLog);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("发起求购"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.myWantLaunch);
              },
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        Container(
          height:1,
          color: Colors.white,
        ),
        ButtonBar(
          alignment:MainAxisAlignment.start,
          buttonPadding:const EdgeInsets.all(1.0),
          children: <Widget>[
            IconTextButton(
              
              label: Text("实名认证"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.identification);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("Steam设置"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.steamSettings);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("绑定微信"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.wechat);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("店铺设置"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.seller);
              },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("帮助中心"),
              onPress: () {
                NavigatorUtils.pushNamed(context, RouteName.helpCenter);
              },
              icon: const Icon(Icons.refresh),
            ),
          ],
        )
      ],
    );
  }
}
