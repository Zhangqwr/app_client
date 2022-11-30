import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/pages/browser/message_handler/page_switcher.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/net_image.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart' as openapi;

import '../../../utils/string_util.dart';

/// 专题页入口卡片
class SectionPage extends StatefulWidget {
  const SectionPage({Key? key, required this.data}) : super(key: key);
  final List<openapi.Swiper> data;

  @override
  State<SectionPage> createState() => _SectionPageState();
}

class _SectionPageState extends State<SectionPage> {
  @override
  Widget build(BuildContext context) {
    final height =
        (MediaQuery.of(context).size.width - Dimens.screenPadding * 2) *
            (149 / 694);
    List<openapi.Swiper>? listData;
    try {
      listData = widget.data;
    } catch (e) {}
    if (listData == null || listData.isEmpty) {
      return Container();
    }

    return Container(
      height: height,
      margin: const EdgeInsets.only(top: 20, left: 0, right: 0),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: Dimens.screenPadding),
        itemCount: listData.length,
        itemBuilder: (context, index) {
          final item = listData![index];
          return SectionItem(
            data: item,
          );
        },
        separatorBuilder: (context, index) => const Divider(
          indent: 8,
        ),
      ),
    );
  }
}

/// 单个Item
class SectionItem extends StatelessWidget {
  final openapi.Swiper data;

  const SectionItem({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 432 / 292,
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(6)),
        child: InkWell(
            onTap: () {
              final urlLink = data.jumpTo;
              if (urlLink == null || urlLink == "null") {
                return;
              }
              PageSwitcher(context).switchByStringMessage(urlLink);
            },
            child: Container(
              child: Stack(
                children: [
                  Positioned(
                      width: 200.customFit,
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // 图标
                            Container(
                              width: 90.customFit,
                              height: 90.customFit,
                              child: NetImage(
                                url: data.imageUrl,
                                fit: BoxFit.contain,
                              ),
                            ),
                            // 多语言标题
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Text(
                                    strToI10n(data.title!),
                                    softWrap: false,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 22.customFit,
                                      color: Colors.black,
                                    ),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ))
                ],
              ),
            )),
      ),
    );
  }
}
