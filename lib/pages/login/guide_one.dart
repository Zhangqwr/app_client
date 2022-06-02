import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/provider/current_locale.dart';
import 'package:cs2go_app/routes/navigator_util.dart';
import 'package:cs2go_app/routes/routers.gr.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GuideOnePage extends StatefulWidget {
  const GuideOnePage({Key? key}) : super(key: key);

  @override
  _GuideOnePageState createState() => _GuideOnePageState();
}

class _GuideOnePageState extends State<GuideOnePage> {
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
      backgroundColor: AppColors.colorFFF,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () => {context.router.popUntilRoot()},
        ),
        title: Text(S.current.transactionProcessCS2GO),
        elevation: 0.5,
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
                    Text(S.current.transactionBasicProcess,
                        style: TextStyle(
                            fontSize: 34.sp, fontWeight: FontWeight.bold)),
                    Gaps.vGap5,
                    Container(
                      color: AppColors.primaryYellow,
                      width: 25,
                      height: 3,
                    ),
                    Gaps.vGap32,

                    /// 流程图
                    Image(
                      image: getGuideImage(),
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
                    title: '1/2 ${S.current.continueLearning}',
                    titleSize: 14,
                    titleColor: AppColors.colorFFF,
                    titleFontWeight: fontWeightBold,
                    minHeight: 40,
                    onPressed: () {
                      NavigatorUtils.push(context, const GuideTwoPageRoute());
                    },
                  ),
                  Gaps.vGap5,
                  // 保留位置使用
                  BtnCustomWidget(
                    title: '',
                    backgroundColor: Colors.transparent,
                    minHeight: 40,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 获取引导视图
  AssetImage getGuideImage() {
    // 默认使用英文
    AssetGenImage result = Assets.images.fitLanguage.guideProcessBasicEn;
    switch (currentLocale.localeEnum) {
      case SupportedLocales.zh:
        result = Assets.images.fitLanguage.guideProcessBasicZh;
        break;
      // case SupportedLocales.en:
      //   result = Assets.images.fitLanguage.guideProcessBasicEn;
      //   break;
      case SupportedLocales.th:
        result = Assets.images.fitLanguage.guideProcessBasicTh;
        break;
    }
    return result.toImageProvider;
  }

  /*
  创建提示信息
   */
  Widget _buildInfosWidget() {
    final infos = [
      S.current.transactionProcessInfoFirst,
      S.current.transactionProcessInfoSecond,
      S.current.transactionProcessInfoThird,
      S.current.transactionProcessInfoFourth,
    ];
    List<Widget> widgets = [];
    for (int i = 0; i < infos.length; i++) {
      final value = infos[i];
      widgets.add(Text(value,
          style: TextStyle(
              fontSize: duSetFontSize(22),
              height: 1.6,
              color: AppColors.color666)));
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
