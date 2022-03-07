import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:flutter/material.dart';

class DemoSliverAppBarPage extends StatefulWidget {
  const DemoSliverAppBarPage({Key? key}) : super(key: key);

  @override
  _DemoSliverAppBarPageState createState() => _DemoSliverAppBarPageState();
}

class _DemoSliverAppBarPageState extends State<DemoSliverAppBarPage>
    with TickerProviderStateMixin {
  bool _floating = false;
  bool _pinned = false;
  bool _snap = false;

  late TabController _tabController;

  final data = <Color?>[
    Colors.purple[50],
    Colors.purple[100],
    Colors.purple[200],
    Colors.purple[300],
    Colors.purple[400],
    Colors.purple[500],
    Colors.purple[600],
    Colors.purple[700],
    Colors.purple[800],
    Colors.purple[900],
    Colors.purple[50],
    Colors.purple[100],
    Colors.purple[200],
    Colors.purple[300],
    Colors.purple[400],
    Colors.purple[500],
    Colors.purple[600],
    Colors.purple[700],
    Colors.purple[800],
    Colors.purple[900],
  ];

  @override
  void initState() {
    // TODO: implement initState
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Container(
              height: 60,
              color: Colors.red,
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              height: 60,
              color: Colors.green,
            ),
          ),
          _buildSliverFixedExtentList()
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    double toolBarHeight = navBarHeight(context);
    double navHeight = toolBarHeight + duPaddingTop(context);
    double headerContentHeight = 100;

    return SliverAppBar(
      toolbarHeight: toolBarHeight,
      expandedHeight: toolBarHeight + headerContentHeight,
      leading: _buildLeading(),
      title: const Text('张风捷特烈'),
      actions: _buildActions(),
      elevation: 5,
      pinned: true,
      floating: true,
      stretch: true,
      backgroundColor: Colors.red,
      flexibleSpace: FlexibleSpaceBar(
        //伸展处布局
        collapseMode: CollapseMode.pin, //视差效果
        stretchModes: const [StretchMode.zoomBackground],
        background: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: Assets.images.my.backgroundPic,
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                color: Colors.green,
                height: navHeight,
              ),
              Container(
                color: Colors.blue,
                height: headerContentHeight,
                width: headerContentHeight,
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLeading() => Container(
      margin: const EdgeInsets.all(10),
      child: Image.asset('asset/images/my/background_pic.png'));

  List<Widget> _buildActions() => <Widget>[
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.star_border,
            color: Colors.white,
          ),
        )
      ];

  Widget _buildSliverFixedExtentList() => SliverFixedExtentList(
        itemExtent: 60,
        delegate: SliverChildBuilderDelegate(
            (_, int index) => Container(
                  alignment: Alignment.center,
                  width: 100,
                  height: 50,
                  color: data[index],
                  child: Text(
                    colorString(data[index]!),
                    style: const TextStyle(color: Colors.white, shadows: [
                      Shadow(
                          color: Colors.black,
                          offset: Offset(.5, .5),
                          blurRadius: 2)
                    ]),
                  ),
                ),
            childCount: data.length),
      );

  String colorString(Color color) =>
      "#${color.value.toRadixString(16).padLeft(8, '0').toUpperCase()}";

  Widget _buildTool() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Wrap(
          direction: Axis.vertical,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            const Text('floating'),
            Switch(
                value: _floating,
                onChanged: (v) {
                  if (_snap && !v) {
                    _snap = false;
                  }
                  setState(() => _floating = v);
                }),
          ],
        ),
        Wrap(
          direction: Axis.vertical,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            const Text('pinned'),
            Switch(
                value: _pinned, onChanged: (v) => setState(() => _pinned = v)),
          ],
        ),
        Wrap(
          direction: Axis.vertical,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            const Text('snap'),
            Switch(
                value: _snap,
                onChanged: (v) {
                  if (_floating) {
                    setState(() => _snap = v);
                  }
                }),
          ],
        )
      ],
    );
  }
}
