import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/steam_utils.dart';
import 'package:cs2go_app/widgets/custom_refresh_list_widget.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:cs2go_app/widgets/yellowButton.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class WantLaunchModel extends ViewStateRefreshListModel<Wanted> {
  int orderStatus = 0; // 默认全部
  @override
  Future<List<Wanted>> loadData({int pageNum = 1}) async {
    final api = getOpenapi().getWantedApi();
    Response<PageWanted> resp =
        await api.wantedMine(status: 1, page: pageNum, size: pageSize);
    if (resp.statusCode == 200 && resp.data!.code == 0) {
      return resp.data!.items.asList();
    }
    return [];
  }
}

class WantDetail extends StatefulWidget {
  WantDetail({Key? key, required this.id}) : super(key: key);

  final int id;

  @override
  State<WantDetail> createState() => _WantDetailState();
}

class _WantDetailState extends State<WantDetail> {
  WantLaunchModel model = WantLaunchModel();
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
    return Column(
      children: <Widget>[
        Container(
          height: 300,
          decoration: BoxDecoration(
            image: new DecorationImage(
              image: new ExactAssetImage(Assets.images.itemBg.path),
              fit: BoxFit.fill,
            ),
          ),
          child: _buildContent(),
        ),
        Expanded(
          child: Container(
            height: MediaQuery.of(context).size.height,
            color: Colors.white,
            child: Column(
              children: [
                _buildSliverContent(),
                Expanded(
                  child: _buildSliverList(),
                ),
                Container(
                  margin: EdgeInsets.only(
                    bottom: 30,
                    left: 15,
                    right: 15,
                  ),
                  child: YellowButtonWidget(
                    text: '终止求购',
                    width: double.infinity,
                    backgroundColor: '#F4443E',
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContent() {
    return Container(
      alignment: Alignment.center,
      child: Column(
        children: [
          AppBar(
            elevation: 0,
            leading: IconButton(
              color: Colours.ADColor('#FFFFFF'),
              icon: Icon(Icons.arrow_back_ios),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            backgroundColor: Colors.transparent,
          ),
          // 物品图
          Expanded(
            child: Container(
              padding: EdgeInsets.only(bottom: 40),
              alignment: Alignment.center,
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '1111',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: Colours.ADColor('#333333'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // 圆角白线
          Container(
            height: 10,
            child: Stack(
              children: <Widget>[
                Positioned(
                  bottom: 0.0,
                  child: Container(
                    height: 10,
                    width: MediaQuery.of(context).size.width,
                    decoration: new BoxDecoration(
                      color: Colors.white,
                      borderRadius: new BorderRadius.only(
                        topLeft: Radius.circular(7),
                        topRight: Radius.circular(7),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 12, right: 12, top: 5),
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '折叠刀（★ StatTrak™） | 传说 (崭新出厂）',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colours.ADColor('#333333'),
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 12, right: 12, top: 10),
          child: RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 14, color: Colours.ADColor('#666666')),
              children: [
                TextSpan(
                  text: '¥ 28.22',
                  style: TextStyle(color: Colours.ADColor('#FFBB34')),
                ),
                TextSpan(text: '（当前最高：¥28.22）'),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 12, right: 12, top: 10, bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '2021.2.23  12:23',
                      style: TextStyle(
                        color: Colours.ADColor('#666666'),
                      ),
                    ),
                  ],
                ),
              ),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                      fontSize: 14, color: Colours.ADColor('#666666')),
                  children: [
                    TextSpan(
                      text: '求购终止',
                      style: TextStyle(color: Colours.ADColor('#F4443E')),
                    ),
                    TextSpan(text: '（2/22）'),
                  ],
                ),
              ),
            ],
          ),
        ),
        // 分割线
        Divider(height: 17, thickness: 7, color: Color(0xFFF6F8F8)),
      ],
    );
  }

  Widget _buildSliverList() {
    return Scaffold(
      body: ProviderWidget<WantLaunchModel>(
        builder: buildBody,
        model: model,
        onModelReady: (model) => model.initData(),
        autoDispose: true,
        child: buildBody(context, model, null),
      ),
    );
  }

  Widget buildBody(BuildContext context, WantLaunchModel model, Widget? child) {
    return CustomRefreshListWidget(
      productRealWidget: () {
        return ListView.separated(
          itemCount: model.list.length,
          separatorBuilder: (context, index) => Divider(
            height: 1,
          ),
          itemBuilder: (context, index) {
            Wanted item = model.list[index];
            return GestureDetector(
              onTap: () {
                //
              },
              child: buildNode(context, item),
            );
          },
        );
      },
      itemCount: model.list.length,
      stateModel: model,
      controller: model.refreshController,
      onRefresh: model.refresh,
      onLoading: model.loadMore,
    );
  }
}

Widget buildNode(BuildContext context, Wanted item) {
  return Padding(
    padding: const EdgeInsets.only(
      left: 15,
      right: 15,
      top: 10,
    ),
    child: Row(
      children: [
        // 物品图
        Container(
          decoration: new BoxDecoration(
            borderRadius: new BorderRadius.all(Radius.circular(6)),
            image: new DecorationImage(
              image: new ExactAssetImage(Assets.images.itemBg.path),
              fit: BoxFit.fill,
            ),
          ),
          height: 59,
          width: 88,
          alignment: Alignment.center,
          child: NetImage(
            height: 87,
            url: SteamUtils.buildImage(
              withToken: '',
            ),
          ),
        ),
        Row(
          children: [
            Container(
              margin: const EdgeInsets.only(
                left: 10,
                right: 5,
              ),
              width: 20,
              height: 20,
              child: ClipOval(
                child: NetImage(
                  fit: BoxFit.cover,
                  placeholder: Assets.images.my.defaultAvatar,
                  url: '',
                ),
              ),
            ),
            Container(
              width: 110,
              alignment: Alignment.centerLeft,
              child: Text(
                '白银协会会长',
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            )
          ],
        ),
        Spacer(),
        Text('2021-2-22 22:23')
      ],
    ),
  );
}
