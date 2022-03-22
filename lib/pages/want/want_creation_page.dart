import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/models/model_extension/extension_steam_item.dart';
import 'package:cs2go_app/pages/want/widgets/want_creation_props.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/widgets/accessory/widgets/accessory_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class WantCreationPage extends StatefulWidget {
  final String? marketHashName;

  const WantCreationPage({Key? key, required this.marketHashName})
      : super(key: key);

  @override
  _WantCreationPageState createState() => _WantCreationPageState();
}

class _WantCreationPageState extends State<WantCreationPage> {
  SteamItem? detailItem;

  Future<void> _initPageData() async {
    // 物品详情
    try {
      final api = getOpenapi().getMarketApi();
      final Response<PackSteamItem> res =
          await api.marketItemDetail(marketHashName: widget.marketHashName);
      if (res.statusCode == 200 && res.data!.code == 0) {
        final data = res.data!.data!;
        detailItem = data;
      }
    } catch (e) {
      Flog(e, mode: FLogMode.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBarTextColor,
      appBar: AppBar(
        backgroundColor: AppColors.appBarTextColor,
        elevation: 0,
        title: const Text('发起求购'),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: _initPageData(),
        builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
          if (snapshot.connectionState == ConnectionState.none ||
              snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryYellow,
              ),
            );
          } else {
            if (snapshot.hasError) {
              return showPlaceholderError(
                context: context,
                onTap: () {
                  _initPageData();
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
          height: 88,
          child: Row(
            children: [
              // 物品图
              Container(
                child: AccessoryImage(
                  url: detailItem!.showIconUrl,
                  borderRadius: AccessoryImage.defaultBorderRadius,
                  aspectRatio: 113 / 74,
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
                      detailItem!.marketName.toString(),
                      maxLines: 100,
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: AppColors.titleFontWeightBold,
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
