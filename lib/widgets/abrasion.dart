import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:flutter/material.dart';

class abrasion extends StatefulWidget {
  abrasion({Key? key}) : super(key: key);

  @override
  _abrasionState createState() => _abrasionState();
}

class _abrasionState extends State<abrasion> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              '磨损：' + '0.32534936070442199707',
              style: TextStyle(
                color: Color(0xFF666666),
                fontSize: 10,
              ),
            ),
          ),
          Container(
            height: 6,
            // decoration: new BoxDecoration(
            //   color: Colors.grey,
            // ),
            child: FractionallySizedBox(
              widthFactor: 0.32534936070442199707,
              // 高度因子
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconFont(
                    IconNames.icon_sanjiaoxing,
                    size: 6,
                  )
                ],
              ),
            ),
          ),
          Container(
            decoration: new BoxDecoration(
              borderRadius: new BorderRadius.all(Radius.circular(8)),
              image: new DecorationImage(
                image: new ExactAssetImage(Assets.images.wearProgressBar.path),
                fit: BoxFit.fill,
              ),
            ),
            height: 4,
          ),
        ],
      ),
    );
  }
}
