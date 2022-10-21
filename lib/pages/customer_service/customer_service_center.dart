import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/mixins/user_observer_mixin.dart';
import 'package:cs2go_app/models/error_custom_init.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:cs2go_app/pages/login/model/login_data.dart';
import 'package:cs2go_app/pages/market/widgets/common_filter_mixin.dart';
import 'package:cs2go_app/pages/section/widgets/section_header.dart';
import 'package:cs2go_app/pages/section/widgets/suit_list_view.dart';
import 'package:cs2go_app/provider/system_message_model.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/string_util.dart';
import 'package:cs2go_app/utils/todo_list/system_message_manager.dart';
import 'package:cs2go_app/utils/tool/event_tracker_page_name.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

/// 客服中心页面
class CustomerServiceCenter extends StatefulWidget {
  const CustomerServiceCenter({Key? key}) : super(key: key);

  @override
  _CustomerServiceCenterState createState() => _CustomerServiceCenterState();
}

class _CustomerServiceCenterState extends State<CustomerServiceCenter> {
  double headerHeight = 200;
  String lineLink =
      "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22redirect%22%2C%22action%22%3A%22window%22%2C%22params%22%3A%7B%22url%22%3A%22https%3A%2F%2Fpage.line.me%2Fcs2go%22%7D%7D";
  String supportEmail = "support@cs2go.com";
  UserModel model = UserModel();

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
        body: Container(
            decoration: const BoxDecoration(color: AppColors.colorFFF),
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // 背景图
                Positioned(
                  left: 0,
                  right: 0,
                  height: headerHeight,
                  child: Image(
                    fit: BoxFit.fitWidth,
                    image: Assets.images.my.customerServiceBg.toImageProvider,
                  ),
                ),
                Positioned(child: _buildAppBar(context)),
                Positioned(
                    left: Dimens.screenPadding,
                    right: Dimens.screenPadding,
                    top: headerHeight - 100,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hi," + (model.hasUser ? model.showName : ""),
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontSize: 40.customFit,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          S.current.gladToServe,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontSize: 24.customFit,
                            color: AppColors.color666,
                          ),
                        )
                      ],
                    )),
                Positioned(
                    left: 0,
                    right: 0,
                    top: headerHeight - 30,
                    height: 500,
                    child: buildContentList(context))
              ],
            )));
  }

  // 创建AppBar
  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      leading: CustomBackButton(
        lightColor: false,
      ),
      backgroundColor: Colors.white.withOpacity(0),
      elevation: 0,
      title: Text(
        S.current.onlineCustomerService,
        style: TextStyle(color: AppColors.color000),
      ),
      centerTitle: true,
    );
  }

  /// 创建内容列表
  Widget buildContentList(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      width: double.infinity,
      height: double.infinity,
      child: AlignedGridView.count(
        padding: EdgeInsets.fromLTRB(0, 0, 0, Dimens.screenPadding),
        crossAxisCount: 1,
        mainAxisSpacing: 0,
        crossAxisSpacing: 10,
        itemCount: 2,
        itemBuilder: (context, index) {
          switch (index) {
            case 0:
              return buildRow(
                  IconFont(
                    IconNames.icon_line_icon,
                    size: 50,
                  ),
                  S.current.offcialCustomerService,
                  S.current.goToLineFeedBack, () {
                PageSwitcher(context).switchByStringMessage(lineLink);
              });
            case 1:
              return buildRow(
                  IconFont(
                    IconNames.icon_mail_icon,
                    size: 50,
                  ),
                  S.current.sendEmail,
                  supportEmail, () {
                Clipboard.setData(ClipboardData(text: supportEmail));
                toastInfo(S.of(context).copySuc);
              });
          }
          return Container();
        },
      ),
    );
  }

  Widget buildRow(
      IconFont icon, String title, String subTitle, void Function() onTap) {
    return InkWell(
        child: Container(
            height: 90,
            margin: EdgeInsets.only(
                left: Dimens.screenPadding,
                right: Dimens.screenPadding,
                top: 10,
                bottom: 10),
            padding: EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  offset: const Offset(0, 2.0),
                  blurRadius: 20.0,
                ),
              ],
            ),
            child: Row(children: [
              icon,
              Container(
                  margin: EdgeInsets.only(left: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(fontSize: 18),
                      ),
                      Text(subTitle)
                    ],
                  ))
            ])),
        onTap: onTap);
  }
}
