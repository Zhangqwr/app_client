import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:flutter/material.dart';

class PageSwitcherTest extends StatelessWidget {
  PageSwitcherTest({Key? key}) : super(key: key);

  /// 若已经复制网页生成的Model数据，直接删除下面的links变量
  final links = [
    PageSwitcherTestItem(
      name: "系统浏览器（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22redirect%22%2C%22action%22%3A%22window%22%2C%22params%22%3A%7B%22url%22%3A%22https%3A%2F%2Fwww.baidu.com%22%7D%7D",
    ),
    PageSwitcherTestItem(
      name: "App内部系统浏览器（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22redirect%22%2C%22action%22%3A%22embed%22%2C%22params%22%3A%7B%22url%22%3A%22https%3A%2F%2Fwww.baidu.com%22%7D%7D",
    ),
    PageSwitcherTestItem(
      name: "打开支付宝（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22redirect%22%2C%22action%22%3A%22system%22%2C%22params%22%3A%7B%22url%22%3A%22alipay%3A%2F%2F%22%7D%7D",
    ),
    PageSwitcherTestItem(
      name: "添加 CS2GO Line 客服（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22redirect%22%2C%22action%22%3A%22window%22%2C%22params%22%3A%7B%22url%22%3A%22https%3A%2F%2Fline.me%2Fti%2Fp%2FoQJ343JxY5%22%7D%7D",
    ),
    PageSwitcherTestItem(
      name: "订单详情（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22push%22%2C%22params%22%3A%7B%22path%22%3A%22%2Forders%2F33%22%7D%7D",
    ),
    PageSwitcherTestItem(
      name: "饰品分类在售详情（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22push%22%2C%22params%22%3A%7B%22path%22%3A%22%2Fmarket%2Fspu%2Fpage%3Fname%3DXM1014%20%7C%20Zombie%20Offensive%20(Well-Worn)%22%7D%7D",
    ),
    PageSwitcherTestItem(
      name: "单个饰品详情页（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22push%22%2C%22params%22%3A%7B%22path%22%3A%22%2Fmarket%2Fsku%2Fpage%3FappAsset%3D730-25201131547%22%7D%7D",
    ),
    PageSwitcherTestItem(
      name: "类型详情页（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22push%22%2C%22params%22%3A%7B%22path%22%3A%22%2Fmarket%2Ftype_detail%3Fname%3DCSGO_Type_SMG%22%7D%7D",
    ),
    PageSwitcherTestItem(
      name: "我的钱包（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22push%22%2C%22params%22%3A%7B%22path%22%3A%22%2Fmy%2Fwallet%22%7D%7D",
    ),
    PageSwitcherTestItem(
      name: "Steam信息页面（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22push%22%2C%22params%22%3A%7B%22path%22%3A%22%2Fsetting%2Fsteam%22%7D%7D",
    ),
    PageSwitcherTestItem(
      name: "登录界面（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22push%22%2C%22params%22%3A%7B%22path%22%3A%22%2Flogin%22%7D%7D",
    ),
    PageSwitcherTestItem(
      name: "商城页（已验证）",
      link:
          "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22tab%22%2C%22params%22%3A%7B%22tab%22%3A%22root-tabs-mall%22%7D%7D",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('跳转测试'),
      ),
      body: ListView(
        children: links
            .map((e) => _buildItemWidget(context, e))
            .toList(growable: false),
      ),
    );
  }

  Widget _buildItemWidget(BuildContext context, PageSwitcherTestItem item) {
    return GestureDetector(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 13, vertical: 5),
        height: 66,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.name),
            Text(
              item.link,
              style: TextStyle(fontSize: 10),
              softWrap: false,
            ),
          ],
        ),
      ),
      onTap: () {
        PageSwitcher(context).switchByStringMessage(item.link);
      },
    );
  }
}

class PageSwitcherTestItem {
  final String name;
  final String link;
  PageSwitcherTestItem({
    required this.name,
    required this.link,
  });
}
