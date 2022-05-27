import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:flutter/cupertino.dart';

extension AssetGenImageExtension on AssetGenImage {
  AssetImage get toImageProvider => AssetImage(path);
}
