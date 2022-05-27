import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/flutter_gifimage.dart';
import 'package:flutter/material.dart';

class DemoShowGifPage extends StatefulWidget {
  const DemoShowGifPage({Key? key}) : super(key: key);

  @override
  _DemoShowGifPageState createState() => _DemoShowGifPageState();
}

class _DemoShowGifPageState extends State<DemoShowGifPage>
    with SingleTickerProviderStateMixin {
  late GifController _gifController;

  @override
  void initState() {
    // TODO: implement initState

    _gifController = GifController(
      vsync: this,
      value: 1,
    );

    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: const Text("自定义处理Gif图片展示过程"),
      ),
      body: CustomScrollView(
        slivers: [
          _buildItem('可以设置循环播放、单次播放，播放具体帧数，播放一次的时长等信息', () {}),
          _buildItem('开始执行循环动画', () {
            _gifController.repeat(
                min: 0, max: 29, period: const Duration(milliseconds: 500));
          }),
          _buildItem('展示结束动画', () {
            _gifController.value = 30;
            _gifController
                .animateTo(59, duration: const Duration(milliseconds: 500))
                .then((value) => _gifController.value = 0);
          }),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 60,
              child: Center(
                child: GifImage(
                  image: Assets.images.gifindicator1.toImageProvider,
                  controller: _gifController,
                  height: 60.0,
                  width: 500.0,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  SliverToBoxAdapter _buildItem(String title, GestureTapCallback? onTap) {
    return SliverToBoxAdapter(
      child: InkWell(
        onTap: onTap,
        child: Container(padding: const EdgeInsets.all(16), child: Text(title)),
      ),
    );
  }
}
