import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';

class WantDetail extends StatefulWidget {
  WantDetail({Key? key, required this.id}) : super(key: key);

  final int id;

  @override
  State<WantDetail> createState() => _WantDetailState();
}

class _WantDetailState extends State<WantDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          _buildSliverAppBar(context),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    double toolBarHeight = navBarHeight(context);
    // double navHeight = toolBarHeight + MediaQuery.of(context).padding.top;
    double headerContentHeight = 220;

    return SliverAppBar(
      toolbarHeight: toolBarHeight,
      expandedHeight: toolBarHeight + headerContentHeight,
      elevation: 0,
      pinned: true,
      floating: true,
      stretch: true,
      leading: IconButton(
        color: Colours.ADColor('#FFFFFF'),
        icon: Icon(Icons.arrow_back_ios),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      flexibleSpace: FlexibleSpaceBar(
        //伸展处布局
        collapseMode: CollapseMode.pin, //视差效果
        stretchModes: [StretchMode.zoomBackground],
        background: Container(
          decoration: new BoxDecoration(
            image: new DecorationImage(
              image: new ExactAssetImage(Assets.images.itemBg.path),
              fit: BoxFit.fill,
            ),
          ),
          child: Stack(
            children: <Widget>[
              Positioned(
                bottom: 0.0,
                child: Container(
                  height: 10,
                  width: MediaQuery.of(context).size.width,
                  decoration: new BoxDecoration(
                    color: Colors.white,
                    borderRadius: new BorderRadius.only(
                      topLeft: Radius.circular(7),
                      topRight: Radius.circular(7),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
