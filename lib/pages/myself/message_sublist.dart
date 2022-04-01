import 'package:badges/badges.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/fonts.dart';
import 'package:cs2go_app/constants/gaps.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/date.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

/*
消息列表Model（通过类型区分不同类型通知）
 */
class MessageSublistModel extends ViewStateRefreshListModel<MessagePush> {
  @override
  Future<List<MessagePush>> loadData({int pageNum = 1}) async {
    final api = BaseNetWork.instance.openapi.getMeApi();
    Response<PageMessagePush> resp =
        await api.messages(page: pageNum, size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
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
              builder: buildFollowClass,
              model: model,
              onModelReady: (model) => model.refresh(),
              autoDispose: true,
              child: buildFollowClass(context, model, null),
            ),
          ),
        ],
      ),
    );
  }

  /*
  创建内容列表
   */
  Widget buildFollowClass(
      BuildContext context, MessageSublistModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          itemCount: model.list.length,
          separatorBuilder: (context, index) {
            return const Divider(
              height: 1,
            );
          },
          itemBuilder: (context, index) {
            final item = model.list[index];
            return buildFollowNode(context, item);
          },
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
      forbidPullUp: true,
      emptyShowImg: Assets.images.placeholder.placeholderEmptyRecord,
      emptyShowStr: S.of(context).placeholderNoNoticeMsg,
    );
  }

  /*
  创建单个收藏品类item
   */
  Widget buildFollowNode(BuildContext context, MessagePush item) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Badge(
            showBadge: item.isRead != null ? !item.isRead! : false,
            toAnimate: false,
            shape: BadgeShape.square,
            borderRadius: BorderRadius.circular(9),
            position: BadgePosition.topEnd(top: 0, end: -5),
            padding: const EdgeInsets.all(3),
            child: Text(
              item.title ?? '',
              style: TextStyle(
                  color: AppColors.fromHex('#55545A'),
                  fontSize: 16,
                  fontWeight: fontWeightBold),
            ),
          ),
          Gaps.vGap8,
          Text(
            item.content ?? '',
            style: TextStyle(color: AppColors.fromHex('#7C7A84'), fontSize: 13),
          ),
          Gaps.vGap8,
          Text(
            item.modifyTime.formattedByYYYYMMDDHHMM,
            style: TextStyle(color: AppColors.fromHex('#ADADAF'), fontSize: 10),
          ),
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
