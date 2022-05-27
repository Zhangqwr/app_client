import 'package:cs2go_app/extensions/asset_gen_image.dart';
import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/material.dart'
    hide RefreshIndicator, RefreshIndicatorState;
import 'package:flutter/widgets.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import 'flutter_gifimage.dart';

/*
  I use my plugin to implements gif effect,this plugin can help you to control gif easily,
  see page to find about usage: (https://github.com/peng8350/flutter_gifimage)
*/
class CustomRefreshHeader extends RefreshIndicator {
  const CustomRefreshHeader({Key? key})
      : super(key: key, height: 80.0, refreshStyle: RefreshStyle.Follow);
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return CustomRefreshHeaderState();
  }
}

class CustomRefreshHeaderState
    extends RefreshIndicatorState<CustomRefreshHeader>
    with SingleTickerProviderStateMixin {
  late GifController _gifController;

  @override
  void initState() {
    // TODO: implement initState
    // init frame is 2
    _gifController = GifController(
      vsync: this,
      value: 1,
    );
    super.initState();
  }

  @override
  void onModeChange(RefreshStatus? mode) {
    // TODO: implement onModeChange
    if (mode == RefreshStatus.refreshing) {
      _gifController.repeat(
          min: 1, max: 15, period: const Duration(milliseconds: 500));
    }
    super.onModeChange(mode);
  }

  @override
  Future<void> endRefresh() {
    // TODO: implement endRefresh
    _gifController.value = 1;
    return _gifController.animateTo(15,
        duration: const Duration(milliseconds: 500));
  }

  @override
  void resetValue() {
    // TODO: implement resetValue
    // reset not ok , the plugin need to update lower
    _gifController.value = 0;
    super.resetValue();
  }

  @override
  Widget buildContent(BuildContext context, RefreshStatus mode) {
    // TODO: implement buildContent
    // return Container(width: 100,height: 80,color: Colors.red,);
    return SizedBox(
      height: 60,
      child: Center(
        child: GifImage(
          image: Assets.images.loadingHeader.toImageProvider,
          controller: _gifController,
          height: 30.0,
          width: 180.0,
        ),
      ),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _gifController.dispose();
    super.dispose();
  }
}
