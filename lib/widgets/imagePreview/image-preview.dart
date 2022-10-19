import 'dart:io';
import 'dart:typed_data';

import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/pages/level_details/model/goods_detail_data.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:permission_handler/permission_handler.dart';

class ImagePreview extends StatefulWidget {
  GoodsDetailData model; // 传参数据
  // Function dismissCallback; // 取消回调

  ImagePreview({
    Key? key,
    required this.model,
    // required this.dismissCallback,
  }) : super(
      key: key
  );

  @override
  _ImagePreviewState createState() => _ImagePreviewState();
}

class _ImagePreviewState extends State<ImagePreview> {

  /*
  * 取消按钮点击事件
  * */
  // _dismissDialog() {
  //   if (widget.dismissCallback != null) {
  //     widget.dismissCallback();
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Stack(children: [
        Center(
            child: ExtendedImage.network(
              widget.model.view2d.toString(),
              fit: BoxFit.contain,
              mode: ExtendedImageMode.gesture,
              initGestureConfigHandler: (state) {
                return GestureConfig(
                  minScale: 0.9,
                  animationMinScale: 0.7,
                  maxScale: 3.0,
                  animationMaxScale: 3.5,
                  speed: 1.0,
                  inertialSpeed: 100.0,
                  initialScale: 1.0,
                  inPageView: false,
                  initialAlignment: InitialAlignment.center,
                );
              },
              loadStateChanged: (ExtendedImageState state) {
                switch (state.extendedImageLoadState) {
                  case LoadState.loading:
                    return Image(
                      width: duSetRadiusSize(232),
                      image: AssetImage(
                          Assets.images.loadingCommon.path),
                    );
                  case LoadState.failed:
                    return Text(
                      S.current.imageLoadingFailed.toString(),
                      style: const TextStyle(color: Colors.white),
                    );
                  case LoadState.completed:
                  // TODO: Handle this case.
                    break;
                }
                return null;
              },
            )),
        // 下载图片
        if (widget.model.view2d != null)
          Positioned(
            bottom: 55.customFit,
            left: 36.customFit,
            child: GestureDetector(
              onTap: () async {
                String _imagePath = widget.model.view2d.toString();
                // 是否开启访问权限
                // await Permission.storage.request().isGranted
                if (await Permission.storage
                    .request()
                    .isGranted) {
                  var response = await Dio().get(_imagePath,
                      options: Options(
                          responseType: ResponseType.bytes));
                  final List<int> url =
                  response.data as List<int>;
                  final result =
                  await ImageGallerySaver.saveImage(
                      Uint8List.fromList(url));
                  // 判断ios还是android,故需要引入 import 'dart:io';
                  if (Platform.isIOS) {
                    if (result != null) {
                      toastInfo(S.current.saveSuccess);
                    } else {
                      toastInfo(S.current.saveFailed);
                    }
                  } else {
                    if (result != null) {
                      toastInfo(S.current.saveSuccess);
                    } else {
                      toastInfo(S.current.saveFailed);
                    }
                  }
                }
              },
              child: Container(
                width: 54.customFit,
                height: 54.customFit,
                margin: const EdgeInsets.only(top: 0),
                decoration: BoxDecoration(
                  color: AppColors.fromHex('#000000', alpha: 0.5),
                  borderRadius:
                  const BorderRadius.all(Radius.circular(4)),
                ),
                padding: const EdgeInsets.all(6),
                child: IconFont(
                  IconNames.icon_download,
                  size: 30,
                  color: '#FFFFFF',
                ),
              ),
            ),
          ),
        // 右上角关闭按钮
        Positioned(
          top: 55.customFit,
          right: 36.customFit,
          child: GestureDetector(
            onTap: () async {
              Navigator.pop(context);
            },
            child: Container(
              width: 54.customFit,
              height: 54.customFit,
              margin: const EdgeInsets.only(top: 0),
              decoration: BoxDecoration(
                color: AppColors.fromHex('#000000', alpha: 0.5),
                borderRadius:
                const BorderRadius.all(Radius.circular(4)),
              ),
              padding: const EdgeInsets.all(8),
              child: IconFont(
                IconNames.icon_close,
                size: 1,
                color: '#FFFFFF',
              ),
            ),
          ),
        ),
      ]),
      type: MaterialType.transparency,
    );
  }
}
