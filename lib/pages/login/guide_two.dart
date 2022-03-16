import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GuideTwoPage extends StatefulWidget {
  const GuideTwoPage({Key? key}) : super(key: key);

  @override
  _GuideTwoPageState createState() => _GuideTwoPageState();
}

class _GuideTwoPageState extends State<GuideTwoPage> {

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () => {context.router.popUntilRoot()},
        ),
        title: const Text("CS2GO交易流程"),
        elevation: 0.0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  Column(children: <Widget>[
                    SizedBox(
                      height: 50.h,
                    ),
                    Text("快速出售流程",
                        style: TextStyle(
                            fontSize: 38.sp, fontWeight: FontWeight.bold)),
                    Gaps.vGap5,
                    Container(
                      color: AppColors.primaryYellow,
                      width: 25,
                      height: 3,
                    ),
                    Gaps.vGap32,

                    /// 流程图
                    Image(
                      image: Assets.images.guideTwo,
                      width: 560.w,
                    ),

                    // 信息
                    Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 26, vertical: 60),
                      width: double.infinity,
                      child: _buildInfosWidget(),
                    ),
                  ])
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 70.w),
              child: Column(
                children: [
                  BtnCustomWidget(
                    title: '我明白了',
                    titleSize: 14,
                    titleColor: AppColors.fromHex('#181723'),
                    minHeight: 40,
                    onPressed: () {
                      context.router.popUntilRoot();
                    },
                  ),
                  Gaps.vGap5,
                  // 保留位置使用
                  BtnCustomWidget(
                    title: '返回上一步',
                    titleSize: 13,
                    titleColor: AppColors.fromHex('#828292'),
                    backgroundColor: Colors.transparent,
                    minHeight: 40,
                    onPressed: () {
                      NavigatorUtils.goBack(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*
  创建提示信息
   */
  Widget _buildInfosWidget() {
    const infos = [
      '1.买家发布求购信息；',
      '2.CS2GO冻结买家求购价值同等余额；',
      '3.卖家在CS2GO APP内向买家发起Steam交易报价；',
      '4.买家回应交易报价，饰品到达买家库存，CS2GO打款给卖家，交易完成。',
    ];
    List<Widget> widgets = [];
    for (int i = 0; i < infos.length; i++) {
      final value = infos[i];
      widgets.add(Text(value,
          style: TextStyle(
              fontSize: duSetFontSize(22),
              height: 1.6,
              color: AppColors.fromHex('#828292'))));
      if (i < infos.length - 1) {
        widgets.add(Gaps.vGap16);
      }
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }
}
