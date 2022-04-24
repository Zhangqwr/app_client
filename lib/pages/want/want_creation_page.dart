import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/accessory_image_ratio.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
import 'package:cs2go_app/pages/want/widgets/want_creation_props.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/ornaments_display.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_simple_cover.dart';
import 'package:cs2go_app/widgets/custom_back_btn.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:openapi/openapi.dart';

/// 发起求购页面
class WantCreationPage extends StatefulWidget {
  final String? marketHashName;

  const WantCreationPage({Key? key, required this.marketHashName})
      : super(key: key);

  @override
  _WantCreationPageState createState() => _WantCreationPageState();
}

class _WantCreationPageState extends State<WantCreationPage> {
  // 用于页面数据异步初始化
  late Future<void>? _calculation;

  SteamItem? detailItem;

  @override
  void initState() {
    super.initState();
    _calculation = _initPageData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _initPageData() async {
    // 物品详情
    try {
      final api = BaseNetWork.instance.openapi.getMarketApi();
      final Response<PackSteamItem> res =
          await api.marketItemDetail(marketHashName: widget.marketHashName);
      if (res.statusCode == 200 && res.data!.code == 0) {
        final data = res.data!.data!;
        detailItem = data;
      }
    } catch (e) {
      Log.e(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorFFF,
      appBar: AppBar(
        leading: const CustomBackButton(),
        backgroundColor: AppColors.colorFFF,
        elevation: 0.2,
        shadowColor: AppColors.listingSplit,
        title: Text(S.current.wantLaunch),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: _calculation,
        builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
          if (snapshot.connectionState == ConnectionState.none ||
              snapshot.connectionState == ConnectionState.waiting) {
            return showPlaceholderLoading(context: context);
          } else {
            if (detailItem == null) {
              return showPlaceholderError(
                context: context,
                onTap: () {
                  setState(() {
                    _calculation = _initPageData();
                  });
                },
              );
            } else {
              return buildBody();
            }
          }
        },
      ),
    );
  }

  Widget buildBody() {
    return ListView(
      children: [
        const SizedBox(
          height: Dimens.gap15,
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.gap15,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 物品图
              SizedBox(
                height: AccessoryImageDimens.h136.h,
                child: AccessorySimpleCover(
                  url: detailItem!.showIconUrl,
                  rarityColor: showRarityStrColor(detailItem?.rarityColor),
                  borderRadius: AccessoryImage.defaultBorderRadius,
                  aspectRatio: AccessoryImageDimens.ratio210_136,
                ),
              ),
              const SizedBox(
                width: Dimens.gap10,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: Dimens.gap4,
                    ),
                    Text(
                      detailItem!.localMarket.toString(),
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: 13.0,
                        color: AppColors.color000,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        const SizedBox(
          height: Dimens.gap15,
        ),
        WantCreationProps(detailItem: detailItem)
      ],
    );
  }
}
