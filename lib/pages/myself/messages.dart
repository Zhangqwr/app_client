import 'package:cs2go_app/pages/myself/message_sublist.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:cs2go_app/widgets/tab_app_bar.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:flutter/material.dart';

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

    var initialIndex = 0;
    for (int i = 0; i < MessageType.values.length; i++) {
      final type = MessageType.values[i];
      if (type == widget.messageType) {
        initialIndex = i;
      }
      switch (type) {
        case MessageType.transaction:
          final dataModel = MessageSublistModel();
          MessageTabItemModel model =
              MessageTabItemModel('transaction', type, '交易通知', dataModel);
          tabLists.add(model);
          break;
        case MessageType.system:
          final dataModel = MessageSublistModel();
          MessageTabItemModel model =
              MessageTabItemModel('transaction', type, '系统通知', dataModel);
          tabLists.add(model);
          break;
        default:
      }
    }

    _tabController = TabController(
        vsync: this, length: tabLists.length, initialIndex: initialIndex);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TabAppBar(
        context: context,
        tabs: tabLists.map((e) => e.title).toList(),
        tabController: _tabController,
        actions: [
          BtnCustomWidget(
            title: '全部已读',
            backgroundColor: Colors.transparent,
            padding: const EdgeInsets.only(right: 16),
            onPressed: _clearMessage,
          )
        ],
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
  void _clearMessage() {
    toastInfo('功能未实现');
  }
}
