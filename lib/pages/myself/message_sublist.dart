import 'package:badges/badges.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:cs2go_app/pages/myself/model/mutable_message.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/*
消息列表Model（通过类型区分不同类型通知）
 */
class MessageSublistModel extends ViewStateRefreshListModel<MutableMessage> {
  readMessageById(int id) {
    list.where((element) => element.base.id == id).forEach((element) {
      element.isRead = true;
    });
    notifyListeners();
  }

  @override
  Future<List<MutableMessage>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getMeApi();
    final resp = await api.messages(page: pageNum, size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items
          .map((p0) => MutableMessage(p0))
          .toList(growable: false);
    }
    return [];
  }
}

/*
消息页面子列表
 */
class MessageSublistPage extends StatefulWidget {
  final MessageSublistModel model;

  const MessageSublistPage({Key? key, required this.model}) : super(key: key);

  @override
  _MessageSublistPageState createState() => _MessageSublistPageState();
}

class _MessageSublistPageState extends State<MessageSublistPage>
    with AutomaticKeepAliveClientMixin {
  late MessageSublistModel model;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    model = widget.model;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Container(
      color: AppColors.appBackground,
      child: Column(
        children: <Widget>[
          Expanded(
            child: ProviderWidget<MessageSublistModel>(
              builder: buildContentList,
              model: model,
              onModelReady: (model) => model.refresh(),
              autoDispose: true,
              child: buildContentList(context, model, null),
            ),
          ),
        ],
      ),
    );
  }

  /*
  创建内容列表
   */
  Widget buildContentList(
      BuildContext context, MessageSublistModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.builder(
          itemCount: model.list.length,
          itemBuilder: (context, index) {
            final item = model.list[index];
            return buildMessageItem(context, item);
          },
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      emptyShowImg: Assets.images.placeholder.placeholderEmptyRecord,
      emptyShowStr: S.of(context).placeholderNoNoticeMsg,
    );
  }

  /*
  创建单个消息item
   */
  Widget buildMessageItem(BuildContext context, MutableMessage item) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () async {
        if (item.base.jumpTo != null) {
          PageSwitcher(context).switchByStringMessage(item.base.jumpTo!);
        }
        await context.read<UserModel>().readMessageByIds([item.base.id]);
        model.readMessageById(item.base.id);
      },
      child: Container(
        color: AppColors.colorFFF,
        padding: const EdgeInsets.only(
          left: Dimens.gap16,
          right: Dimens.gap16,
          top: Dimens.gap20,
          bottom: Dimens.gap15,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Badge(
              showBadge: !item.isRead,
              toAnimate: false,
              elevation: 0,
              shape: BadgeShape.square,
              borderRadius: BorderRadius.circular(9),
              position: BadgePosition.topEnd(top: 0, end: -5),
              padding: const EdgeInsets.all(3),
              child: Text(
                item.base.title ?? '',
                style: TextStyle(
                    color: AppColors.color333,
                    fontSize: 30.customFit,
                    fontWeight: fontWeightBold),
              ),
            ),
            Gaps.vGap8,
            Text(
              item.base.content ?? '',
              style:
                  TextStyle(color: AppColors.color666, fontSize: 26.customFit),
            ),
            Gaps.vGap8,
            Text(
              item.base.createTime.formattedByYYYYMMDDHHMM,
              style:
                  TextStyle(color: AppColors.color999, fontSize: 20.customFit),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
