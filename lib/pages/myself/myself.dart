import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:app_client/constants/colors.dart';
import 'package:app_client/constants/gaps.dart';
import 'package:app_client/constants/pair.dart';
import 'package:app_client/gen/assets.gen.dart';
import 'package:app_client/models/view_model/user_model.dart';
import 'package:app_client/routes/navigator_util.dart';
import 'package:app_client/routes/routeName.dart';
import 'package:app_client/utils/log_utils.dart';
import 'package:app_client/widgets/toast.dart';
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
                onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconButton(
              onPressed: () { logger.i("MaterialButton"); },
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
                  image: AssetImage(Assets.images.homeIconDefaultBusinessAvatar.path),
                  fit: BoxFit.cover
              ),
            ),
            child: MaterialButton(
              color: Colors.transparent, onPressed: () { logger.i("MaterialButton"); },
            ),
    )
        ),
      ),
      Container( width:5 ),

      MaterialButton(
          onPressed: () { logger.i("MaterialButton"); },
          child:Text("我的名字"),
      ),
    ]),

        ButtonBar(
          alignment:MainAxisAlignment.start,
          buttonPadding:const EdgeInsets.all(3.0),
          children: <Widget>[
            MaterialButton(
              onPressed: () { logger.i("MaterialButton"); },
              child:Column(
                  children: <Widget>[
                    Text("0"),
                    Text("我的钱包"),
            ]
              )
            ),
            MaterialButton(
                onPressed: () { logger.i("MaterialButton"); },
                child:Column(
                    children: <Widget>[
                      Text("0"),
                      Text("关注单品"),
                    ]
                )
            ),
            MaterialButton(
                onPressed: () { logger.i("MaterialButton"); },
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
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              label: Text("等待报价"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              label: Text("购买记录"),
              onPress: () { logger.i("MaterialButton"); },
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
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              label: Text("在售管理"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("等待发货"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("出售记录"),
              onPress: () { logger.i("MaterialButton"); },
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
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("正在求购"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("求购记录"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("发起求购"),
              onPress: () { logger.i("MaterialButton"); },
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
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("Steam设置"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("绑定微信"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("店铺设置"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("帮助中心"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
          ],
        )
      ],
    );
  }
}
