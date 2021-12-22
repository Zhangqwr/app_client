import 'package:flutter/gestures.dart';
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
          height: 100,
          color: Colors.transparent,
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
          buttonPadding:const EdgeInsets.symmetric(horizontal: 16.0),
          children: <Widget>[
            new IconButton(
              color: Colors.yellowAccent,
              tooltip: "1",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "2",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "3",
              onPressed: () { logger.i("MaterialButton"); },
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
          buttonPadding:const EdgeInsets.symmetric(horizontal: 16.0),
          children: <Widget>[
            new IconButton(
              color: Colors.yellowAccent,
              tooltip: "1",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "2",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "3",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "4",
              onPressed: () { logger.i("MaterialButton"); },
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
          buttonPadding:const EdgeInsets.symmetric(horizontal: 16.0),
          children: <Widget>[
            new IconButton(
              color: Colors.yellowAccent,
              tooltip: "1",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "2",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "3",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "4",
              onPressed: () { logger.i("MaterialButton"); },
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
          buttonPadding:const EdgeInsets.symmetric(horizontal:20.0),
          children: <Widget>[
            new IconButton(
              color: Colors.yellowAccent,
              tooltip: "1",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "2",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "3",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "4",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
            new IconButton(
              color: Colors.redAccent,
              tooltip: "5",
              onPressed: () { logger.i("MaterialButton"); },
              icon: const Icon(Icons.refresh),
            ),
          ],
        )
      ],
    );
  }
}
