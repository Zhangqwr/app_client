import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';

class DemoNetImagePage extends StatefulWidget {
  const DemoNetImagePage({Key? key}) : super(key: key);

  @override
  _DemoNetImagePageState createState() => _DemoNetImagePageState();
}

class _DemoNetImagePageState extends State<DemoNetImagePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: const Text("加载网络图片"),
      ),
      body: Column(
        children: [
          const Text('支持网络图片内存及硬盘缓存'),
          SizedBox(
            width: 200,
            height: 200,
            child: NetImage(
              fit: BoxFit.cover,
              placeholder: Assets.images.home.logoPic.toImageProvider,
              url:
                  'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fpic41.nipic.com%2F20140518%2F4135003_102025858000_2.jpg&refer=http%3A%2F%2Fpic41.nipic.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1646996323&t=4463230565f586b64c90b8839b61a5ec',
            ),
          ),
        ],
      ),
    );
  }
}
