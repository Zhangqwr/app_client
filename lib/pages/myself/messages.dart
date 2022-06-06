import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/view_model/user_model.dart';
import 'package:cs2go_app/pages/myself/message_sublist.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:cs2go_app/widgets/tab_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 消息类型
enum MessageType {
  transaction, // 交易消息
  system, // 系统消息
}

// 消息界面单个菜单对应的Model
class MessageTabItemModel extends Object {
  String key;
  MessageType type;
  String title;
  MessageSublistModel model;

  MessageTabItemModel(this.key, this.type, this.title, this.model);
}

/// 消息中心页面
class MessagesPage extends StatefulWidget {
  final MessageType? messageType;

  const MessagesPage({Key? key, this.messageType}) : super(key: key);

  @override
  _MessagesPageState createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage>
    with SingleTickerProviderStateMixin {
  List<MessageTabItemModel> tabLists = [];
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    context.read<UserModel>().clearUnreadMessage();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void initTabs() {
    if (tabLists.isEmpty) {
      var initialIndex = 0;
      for (int i = 0; i < MessageType.values.length; i++) {
        final type = MessageType.values[i];
        if (type == widget.messageType) {
          initialIndex = i;
        }
        switch (type) {
          case MessageType.transaction:
            final dataModel = MessageSublistModel();
            MessageTabItemModel model = MessageTabItemModel('transaction', type,
                S.of(context).noticeTransaction, dataModel);
            tabLists.add(model);
            break;
          case MessageType.system:
            final dataModel = MessageSublistModel();
            MessageTabItemModel model = MessageTabItemModel(
                'transaction', type, S.of(context).noticeSystem, dataModel);
            tabLists.add(model);
            break;
          default:
        }
      }

      _tabController = TabController(
          vsync: this, length: tabLists.length, initialIndex: initialIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    initTabs();
    return Scaffold(
      appBar: TabAppBar(
        context: context,
        tabs: tabLists.map((e) => e.title).toList(),
        tabController: _tabController,
        leading: const CustomBackButton(),
        elevation: 1,
        // 屏蔽全部已读按钮
        // actions: [
        // BtnCustomWidget(
        //   title: S.of(context).allHadRead,
        //   backgroundColor: Colors.transparent,
        //   padding: const EdgeInsets.only(right: 16),
        //   onPressed: _clearMessage,
        // )
        // ],
      ),
      body: _buildTabBarView(),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
        controller: _tabController, children: _getTabBarViewSubView());
  }

  List<Widget> _getTabBarViewSubView() {
    List<Widget> children = [];
    for (var element in tabLists) {
      children.add(MessageSublistPage(
        model: element.model,
      ));
    }
    return children;
  }

  /*
  清除消息通知
   */
  // void _clearMessage() {
  //   toastInfo('功能未实现');
  // }
}
