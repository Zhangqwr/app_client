# 路由管理
# 使用 [watch] 标志监视文件系统以进行必要的编辑和重建。
flutter packages pub run build_runner watch
# 使用生成器运行一次并退出使用
flutter packages pub run build_runner build

# 自我升级
flutter upgrade

# 运行web版本
flutter run web   


# 创建web
 flutter create .
 
# 屏幕适配
1、使用系统提供的MediaQuery进行适配
final double topPadding = MediaQuery.of(context).padding.top;
final double bottomPadding = MediaQuery.of(context).padding.bottom;

# 国际化适配
1、在lib/l10n文件夹下的文件内分别添加对应的名称
2、在使用的地方导入import 'package:app_client/generated/l10n.dart';
3、'${S.of(context).xxx}',