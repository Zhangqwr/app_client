import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/constants/dimens.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/btn_custom_widget.dart';
import 'package:flutter/material.dart';

import 'base/skeleton_loader.dart';

/// 骨架图_饰品详情页
class SkeletonAccessoryDetail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final columnSpace = SizedBox(
      height: 10,
    );
    final rowSpace = SizedBox(
      width: 10,
    );
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          Expanded(
              child: ListView(
            physics: NeverScrollableScrollPhysics(),
            children: [
              AspectRatio(
                aspectRatio: 100 / 65.6, // 横纵比(小图)
                child: Container(
                  color: AppColors.colorF5,
                  height: 100,
                ),
              ),
              SkeletonLoader(
                builder: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: Dimens.screenPadding, vertical: 12),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              width: double.infinity,
                              height: 20,
                              color: Colors.white,
                            ),
                            columnSpace,
                            Container(
                              width: 50,
                              height: 20,
                              color: Colors.white,
                            ),
                            columnSpace,
                            Row(
                              children: [
                                Container(
                                  width: 50,
                                  height: 20,
                                  color: Colors.white,
                                ),
                                rowSpace,
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    height: 20,
                                    color: Colors.white,
                                  ),
                                )
                              ],
                            ),
                            columnSpace,
                            Container(
                              width: double.infinity,
                              height: 20,
                              color: Colors.white,
                            ),
                            columnSpace,
                            Row(
                              children: [
                                Container(
                                  width: 50,
                                  height: 20,
                                  color: Colors.white,
                                ),
                                rowSpace,
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    height: 20,
                                    color: Colors.white,
                                  ),
                                )
                              ],
                            ),
                            columnSpace,
                            Container(
                              width: double.infinity,
                              height: 20,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                items: 1,
                direction: SkeletonDirection.ltr,
              ),
              Container(
                color: AppColors.colorF5,
                height: 6,
              ),
              SkeletonLoader(
                builder: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: Dimens.screenPadding, vertical: 12),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              width: double.infinity,
                              height: 20,
                              color: Colors.white,
                            ),
                            columnSpace,
                            Container(
                              width: 50,
                              height: 20,
                              color: Colors.white,
                            ),
                            columnSpace,
                            Row(
                              children: [
                                Container(
                                  width: 50,
                                  height: 20,
                                  color: Colors.white,
                                ),
                                rowSpace,
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    height: 20,
                                    color: Colors.white,
                                  ),
                                )
                              ],
                            ),
                            columnSpace,
                            Container(
                              width: double.infinity,
                              height: 20,
                              color: Colors.white,
                            ),
                            columnSpace,
                            Row(
                              children: [
                                Container(
                                  width: 50,
                                  height: 20,
                                  color: Colors.white,
                                ),
                                rowSpace,
                                Expanded(
                                  child: Container(
                                    width: double.infinity,
                                    height: 20,
                                    color: Colors.white,
                                  ),
                                )
                              ],
                            ),
                            columnSpace,
                            Container(
                              width: double.infinity,
                              height: 20,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                items: 1,
                direction: SkeletonDirection.ltr,
              ),
            ],
          )),
          Container(
            padding: EdgeInsets.only(bottom: duPaddingBottom(context)),
            decoration: const BoxDecoration(
                color: AppColors.colorFFF,
                border: Border(
                  top: BorderSide(color: AppColors.colorF5, width: .5),
                )),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    color: Color(0xFFF8F8F8),
                    width: 90,
                    height: 20,
                  ),
                  BtnCustomWidget(
                    title: "",
                    minWidth: 90,
                    titleSize: 13,
                    titleColor: AppColors.colorFFF,
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 30),
                    onPressed: () async {},
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
