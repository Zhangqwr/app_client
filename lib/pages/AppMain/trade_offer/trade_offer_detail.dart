import 'package:flutter/material.dart';
import 'package:guard/constants/colors.dart';
import 'package:guard/constants/dimens.dart';
import 'package:guard/constants/pair.dart';
import 'package:guard/gen/assets.gen.dart';
import 'package:guard/models/trade_info_entity.dart';
import 'package:guard/models/view_model/trade_info_model.dart';
import 'package:guard/pages/Login/AuthToken.dart';
import 'package:guard/widgets/item.dart';
import 'package:guard/constants/gaps.dart';
import 'package:guard/widgets/my_button.dart';
import 'package:guard/repositorys/repository.dart';
import 'package:guard/models/offer_detail_entity.dart';
import 'package:guard/models/view_model/user_model.dart';
import 'package:guard/models/trade_offers_entity.dart';
import 'package:guard/routes/navigator_util.dart';
import 'package:guard/widgets/toast.dart';
import 'package:provider/provider.dart';
import 'package:guard/models/api_result_entity.dart';

class TradeOfferDetail extends StatefulWidget {
  TradeOfferDetail({Key? key, this.offerId}) : super(key: key);

  final String? offerId;


  @override
  _TradeOfferDetailState createState() => _TradeOfferDetailState(offerId!);
}

Widget _buildBottomMenu(BuildContext context, OfferDetailData detail) {
  return Container(
    height: 60.0,
    padding: const EdgeInsets.symmetric(horizontal: 16.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Expanded(
          flex: 2,
          child: MyButton(
            backgroundColor: Colours.color_theme_EDFF,
            fontSize: Dimens.font_sp15,
            textColor: Colours.button_color,
            text: '拒绝',
            minHeight: 45,
            onPressed:  () =>showDialog<String>(
              context: context,
              builder: (BuildContext context) => AlertDialog(
                title: const Text('VSN'),
                content: const Text('您确定拒绝此请求吗？'),
                actions: <Widget>[
                  TextButton(
                    onPressed: () => NavigatorUtils.goBack(context),
                    child: const Text('取消'),
                  ),
                  TextButton(
                    onPressed: () async{
                      // final result = await Navigator.push(
                      //   context,
                      //   // We'll create the SelectionScreen in the next step!
                      //   new MaterialPageRoute(builder: (context) => new AuthToken()),
                      // );
                      // if(result){
                        ApiResultEntity rs = await Repository.replyConfirm(detail.offerId!,(detail.state==-1?4:3));
                        if(rs.code == 0) {
                          toastInfo("已拒绝");
                          Navigator.of(context).pop("refresh");
                          Navigator.of(context).pop("refresh");
                        }else{
                          toastInfo("拒绝失败："+rs.msg);
                          Navigator.pop(context);
                        }
                      // }

                    },
                    child: const Text('确定'),
                  ),
                ],
              ),
            ),
          ),
        ),

        Gaps.hGap16,
        Expanded(
          flex: 1,
          child: MyButton(
            backgroundColor: Colours.app_main,
            fontSize: Dimens.font_sp15,
            textColor: Colours.color_theme_EDFF,
            text: '同意',
            minHeight: 45,
            onPressed: () =>showDialog<String>(
              context: context,
              builder: (BuildContext context) => AlertDialog(
                title: const Text('VSN'),
                content: const Text('您确定同意此交易吗？'),
                actions: <Widget>[
                  TextButton(
                    onPressed: () => NavigatorUtils.goBack(context),
                    child: const Text('取消'),
                  ),
                  TextButton(
                    onPressed:  () async{
                      // final result = await Navigator.push(
                      //   context,
                      //   // We'll create the SelectionScreen in the next step!
                      //   new MaterialPageRoute(builder: (context) => new AuthToken()),
                      // );
                      // if(result){
                        int toState = 1;
                        if(detail.state==-2){
                          toState = 2;
                        }
                        ApiResultEntity rs = await Repository.replyConfirm(detail.offerId!,toState);
                        if(rs.code == 0) {
                          toastInfo("已同意");
                          Navigator.of(context).pop("refresh");
                          Navigator.of(context).pop("refresh");
                        }else{
                          toastInfo("同意失败："+rs.msg);
                          Navigator.pop(context);
                        }
                      // }

                    },
                    child: const Text('确定'),
                  ),
                ],
              ),
            ),
          ),
        ),

      ],
    ),
  );
}

Widget _buildItem(BuildContext context, TradeOffersDataItem item) {
  return Item(
    title: item.name!,
    images: item.iconUrl!,
    onTap: () {},
  );
}
// itemStatus: 0:接收的物品 1:发送的物品
Widget _buildItemListy(
    BuildContext context, OfferDetailData item,int itemStatus) {

  if(item == null){
    return Text("");
  }
  String statepred = "";
  List<TradeOffersDataItem>? items = item.receiverItems;
  Color color = Colours.color_theme_EDFF;
  // 如果当前用户是2 接收方
  if (item.direction==2) {
    if(itemStatus == 0){
      statepred = '获得（';
      items = item.senderItems;
    }else{
      statepred = '失去（';
      color = Colours.color_theme_D243;
    }
  }
  // 如果当前用户是1 发送方
  if (item.direction==1) {
    if(itemStatus == 0){
      statepred = '失去（';
      items = item.senderItems;
      color = Colours.color_theme_D243;
    }else{
      statepred = '获得（';
    }
  }

  int itemCount = (items==null)?0:items.length;
  return Container(
    // width: double.infinity,
    // 宽度占满全屏
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colours.transaction_bg),
    // 设置背景颜色
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          // ignore: unrelated_type_equality_checks
          '您将' + statepred + itemCount.toString() + '）件',
          style: TextStyle(
              color: color,
              fontSize: Dimens.font_sp14),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: itemCount,
          itemBuilder: (_, index) => _buildItem(context, items![index]),
        ),
      ],
    ),
  );
}

Widget _buildList(BuildContext context, OfferDetailData detail) {
  var model = Provider.of<UserModel>(context);
  // 根据item与当前user的信息比较来判断方向
  if (detail.receiverOpenId == model.user!.openId) {
    detail.direction = 2;
  } else if (detail.senderOpenId == model.user!.openId) {
    detail.direction = 1;
  }
  return Column(
    children: [
      Expanded(
        // 可滑动区域
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding:const EdgeInsets.only(top: 10),
                child:Text(detail.createTime.toString(),style: TextStyle(color: Colors.white),)
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 15, top: 10, right: 14, bottom: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 100,
                      padding: const EdgeInsets.only(left: 15,bottom:10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10,left:8),
                            child:FadeInImage.assetNetwork(
                              placeholder: Assets.images.homeIconDefaultBusinessAvatar.path,
                              fit: BoxFit.contain,
                              image: detail.direction==1?detail.senderAvatar!:detail.receiverAvatar!,
                              width: 50.0,
                              height: 50.0,
                            )
                          ),
                          Text(
                            detail.direction==1?detail.senderName!:detail.receiverName!,
                            style: TextStyle(
                                fontSize: Dimens.font_sp18,
                                color: Colours.color_text,
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 100,
                      padding: const EdgeInsets.only(left: 15,bottom:10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                              padding: const EdgeInsets.only(bottom: 10,left:8),
                              child:Image.asset(Assets.images.home.tradeIcon.path,
                                width: 50.0,
                                height: 50.0,
                              )
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 100,
                      padding: const EdgeInsets.only(left: 15,bottom:10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                              padding: const EdgeInsets.only(bottom: 10,left:8),
                              child:FadeInImage.assetNetwork(
                                placeholder: Assets.images.homeIconDefaultBusinessAvatar.path,
                                fit: BoxFit.contain,
                                image: detail.direction==1?detail.receiverAvatar!:detail.senderAvatar!,
                                width: 50.0,
                                height: 50.0,
                              )
                          ),
                          Text(
                            detail.direction==1?detail.receiverName!:detail.senderName!,
                            style: TextStyle(
                                fontSize: Dimens.font_sp18,
                                color: Colours.color_text,
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),


                  ],
                ),
              ),
              _buildTradeInfo(context, detail),
              // 接收方物品
              _buildItemListy(context, detail,0),
              Container(
                height: 7,
                decoration: BoxDecoration(
                  color: Colours.tradingSplit,
                ),
              ),
              // 发送方物品
              _buildItemListy(context, detail,1),
            ],
          ),
          // 用户信息
        ),
      ),
      // 底部按钮
      _buildBottomMenu(context, detail)
    ],
  );
}

Widget _buildTradeInfo(BuildContext context, OfferDetailData detail) {
  return Container(
    width: double.infinity,
    color: Colours.transaction_bg,

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Container(
          height: 7,
          decoration: BoxDecoration(
            color: Colours.tradingSplit,
          ),
        ),
        Container(
          padding:const EdgeInsets.all(14),
        child:Column(
          children:[Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text("与此用户交易次数：",style: TextStyle(fontSize:Dimens.font_sp12,color: AppColors.secondaryElement)),
              Text(detail.tradeInfoData!.tradeCount.toString(),style: TextStyle(fontSize:Dimens.font_sp12,color: AppColors.secondaryElement)),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text("对方注册时间：",style: TextStyle(fontSize:Dimens.font_sp12,color: AppColors.secondaryElement)),
              Text(detail.tradeInfoData!.createTime.toString(),style: TextStyle(fontSize:Dimens.font_sp12,color: AppColors.secondaryElement)),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text("对方VSN ID：",style: TextStyle(fontSize:Dimens.font_sp12,color: AppColors.secondaryElement)),
              Text(detail.tradeInfoData!.objOpenId.toString(),style: TextStyle(fontSize:Dimens.font_sp12,color: AppColors.secondaryElement)),
            ],
          )],
        ),
        ),
        Container(
          height: 7,
          decoration: BoxDecoration(
            color: Colours.tradingSplit,
          ),
        ),
      ],
    ),
  );
}

class _TradeOfferDetailState extends State<TradeOfferDetail> {
  String offerId;
  TradeInfoData tradeInfoData = new TradeInfoData();


  Widget buildBody(BuildContext context, OfferDetailData? detail) {
    if (detail == null || detail.offerId == null) {
      return Container(
        // margin: EdgeInsets.only(bottom: 10, left: 10, right: 10),
        width: double.infinity,
        height:double.infinity,
        decoration: BoxDecoration(
          color: Colours.transaction_bg,
        ),
        child: Text("正在刷新",style:TextStyle(color: Colors.white),textAlign: TextAlign.center),
      );
    }
    return Container(
      // margin: EdgeInsets.only(bottom: 10, left: 10, right: 10),
      decoration: BoxDecoration(
        color: Colours.transaction_bg,
        // //设置四周圆角 角度
        // borderRadius: BorderRadius.all(Radius.circular(4.0)),
        // //设置四周边框
        // border: Border.all(width: 1, color: AppColors.appBackground),
      ),
      child: _buildList(context, detail),
    );
  }

  _TradeOfferDetailState(this.offerId);

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<UserModel>(context);
    return Scaffold(
      appBar: AppBar(
          centerTitle: true,
          title: Text(
            '交易报价',
            style: Style.white18,
          ),
          backgroundColor: AppColors.appBackground),
      body: FutureBuilder(
        future: Repository.tradeOfferDetail(offerId,model.user!.openId),
        initialData: OfferDetailData(),
        builder:
            (BuildContext context, AsyncSnapshot<OfferDetailData?> snapshot) {
          return buildBody(context, snapshot.data);
        },
      ),
    );
  }

}
