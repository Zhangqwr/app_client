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

        Container(
          height:100,
          color: Colors.transparent,
        ),

      Flex(
    // direction: Axis.vertical,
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
              
              label: Text("1"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("2"),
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
              label: Text("1"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              label: Text("2"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("3"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("4"),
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
              
              label: Text("1"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("2"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("3"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("4"),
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
          buttonPadding:const EdgeInsets.all(3.0),
          children: <Widget>[
            IconTextButton(
              
              label: Text("1"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("2"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("3"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("4"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            IconTextButton(
              
              label: Text("5"),
              onPress: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
          ],
        )
      ],
    );
  }
}
