import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';
import 'package:auto_route/auto_route.dart';
import 'package:cs2go_app/api/api.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/generated/l10n.dart';
import 'package:cs2go_app/iconfont/icon_font.dart';
import 'package:cs2go_app/utils/flutter_log.dart';
import 'package:cs2go_app/utils/screen.dart';
import 'package:cs2go_app/utils/tool/event_tracker.dart';
import 'package:cs2go_app/utils/tool/event_tracker_router_observer.dart';
import 'package:cs2go_app/widgets/custom_gesture_detector.dart';
import 'package:cs2go_app/widgets/share/facebook_share.dart';
import 'package:cs2go_app/widgets/share/line_share.dart';
import 'package:cs2go_app/widgets/share/share_content.dart';
import 'package:cs2go_app/widgets/share/share_platform_picker.dart';
import 'package:cs2go_app/widgets/toast.dart';
import 'package:dio/dio.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:openapi/openapi.dart';
import 'package:permission_handler/permission_handler.dart';

/// 预览2D检视图
preview2DImage(
    {required BuildContext context,
    required String? hashName,
    required String? categoryType,
    required String url}) {
  EventTrackerSku.look2DAnalysis(context, hashName, categoryType);
  showDialog(
      context: context,
      useSafeArea: false,
      barrierColor: Colors.transparent,
      builder: (context) => Goods2dPreview(
            url: url,
          ));
}

/// 武器2D检视图预览组件
class Goods2dPreview extends StatefulWidget {
  /// 图片链接
  final String url;

  const Goods2dPreview({Key? key, required this.url}) : super(key: key);

  @override
  _Goods2dPreviewState createState() => _Goods2dPreviewState();
}

class _Goods2dPreviewState extends State<Goods2dPreview> {
  final double toolBarHeight = 60;
  final String customMark = "look_2D_analysis";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        child: BackdropFilter(
          //背景滤镜
          filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30), //背景模糊化
          child: Container(
            alignment: Alignment.center,
            color: Colors.black.withOpacity(0.7),
            child: Stack(
              children: [
                Positioned(
                    top: 0,
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      child: ExtendedImage.network(
                        widget.url,
                        fit: BoxFit.contain,
                        width: double.infinity,
                        height: double.infinity,
                        mode: ExtendedImageMode.gesture,
                        initGestureConfigHandler: (state) {
                          return GestureConfig(
                            minScale: 1.0,
                            animationMinScale: 1.0,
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
                      ),
                    )),
                Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 100.0,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.5),
                          ],
                        ),
                      ),
                    )),
                Positioned(
                    bottom: MediaQuery.of(context).padding.bottom,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: toolBarHeight,
                      child: Row(
                        children: [
                          Expanded(
                            child: CustomGestureDetector(
                              onTap: shareMethod,
                              child: Center(
                                child: IconFont(
                                  IconNames.icon_share_1,
                                  size: 15,
                                  color: '#FFFFFF',
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: CustomGestureDetector(
                              onTap: closeMethod,
                              child: Center(
                                child: IconFont(
                                  IconNames.icon_close_1,
                                  size: 15,
                                  color: '#FFFFFF',
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: CustomGestureDetector(
                              onTap: downloadMethod,
                              child: Center(
                                child: IconFont(
                                  IconNames.icon_download_2,
                                  size: 15,
                                  color: '#FFFFFF',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 下载图片
  downloadMethod() async {
    String _imagePath = widget.url;

    Permission filePermission =
        Platform.isIOS ? Permission.photos : Permission.storage;
    var status = await filePermission.status;
    if (!status.isGranted) {
      status = await filePermission.request();
    }
    // 全部授权&部分授权都可以保存照片，都视为允许
    final allowSave = status.isGranted || status.isLimited;
    if (allowSave) {
      var response = await Dio()
          .get(_imagePath, options: Options(responseType: ResponseType.bytes));
      final List<int> url = response.data as List<int>;
      final result = await ImageGallerySaver.saveImage(Uint8List.fromList(url));
      if (result != null) {
        toastInfo(S.current.saveSuccess);
      } else {
        toastInfo(S.current.saveFailed);
      }
    } else {
      toastInfo(S.current.saveFailed);
    }
  }

  /// 分享图片
  shareMethod() async {
    EventTrackerShare.clickShareBtn(
        current: getCurrentRoutePath(context.router), customMark: customMark);
    final content = ShareContent();
    SharePlatformPicker(
            content: content,
            enabledPlatforms: [SharePlatform.facebook, SharePlatform.line],
            selectedCallBack: confirmShare)
        .present(context);
  }

  confirmShare(SharePlatform platform) async {
    if (platform == SharePlatform.none) {
      return;
    }
    // 第一步：下载
    await downloadMethod();

    // 第二步：调起对应的应用
    Future<void>.delayed(const Duration(milliseconds: 500), () {
      switch (platform) {
        case SharePlatform.facebook:
          reportShareFinished("facebook");
          FacebookShare.justOpen();
          break;
        case SharePlatform.line:
          reportShareFinished("line");
          LineShare.justOpen();
          break;
        default:
          break;
      }
    });
  }

  /// 上报完成2D分享
  reportShareFinished(String channel) async {
    try {
      EventTrackerShare.clickShareChannelBtn(
          current: getCurrentRoutePath(context.router),
          channel: channel,
          customMark: customMark);
      final respSellerInfo = await BaseNetWork.instance.openapi
          .getPromotionApi()
          .inspectResultReported(
              inspectResultReportReq:
                  InspectResultReportReq((b) => b..type = 1));
      final result = respSellerInfo.data?.data;
      if (result == true) {
        Log.d('2D分享上报成功');
      }
    } catch (e) {
      Log.d('2D分享上报失败');
    }
  }

  /// 关闭预览
  closeMethod() {
    Navigator.pop(context);
  }
}
