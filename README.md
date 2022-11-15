# 路由管理
# 使用 [watch] 标志监视文件系统以进行必要的编辑和重建。
flutter packages pub run build_runner watch
# 使用生成器运行一次并退出使用（每次更新路由都需要执行）
flutter packages pub run build_runner build

# 自我升级
flutter upgrade

# 运行web版本
flutter run web   

# 创建web
 flutter create .

# 创建依赖项目
openapi-generator-cli generate -g dart-dio-next -i http://localhost:5555/openapi.json -o openapi

cd openapi

flutter pub run build_runner build --delete-conflicting-outputs

git add *

git commit -a -m "build"

git push origin master


# 多环境切换，增加以下option，配置项参考 lib/env_config.dart,缺省默认为debug环境
--dart-define=DART_DEFINE_APP_ENV=debug
 
# 屏幕适配
1、使用三方库‘flutter_screenutil’根据设计图尺寸进行适配（https://github.com/OpenFlutter/flutter_screenutil/blob/master/README_CN.md）
2、在使用的地方导入import 'package:cs2go_app/utils/screen.dart';
3、根据需求进行宽、高、字体进行适配

# 国际化适配
1、在lib/l10n文件夹下的文件内分别添加对应的名称
2、在使用的地方导入import 'package:cs2go_app/generated/l10n.dart';
3、'${S.of(context).xxx}',
4、使用多语言，需要在Android Studio安装插件‘Flutter Intl’，添加完对应字段即可生成响应代码，如果插件无法自动生成，可以执行命令‘flutter --no-color pub global run intl_utils:generate’进行生成
5、快捷生成请执行 make intl
6、如果更新一直提示对应的库有问题（查找旧版库），flutter pub global list（查看intl_utils版本是否过时），flutter pub global deactivate intl_utils（若过时，卸载），flutter pub global activate intl_utils xxx（安装最新版本）

# 图片加载框架使用
通过组件NetImage进行调用
Assets生成：
flutter packages pub run build_runner build

# 有问题的三方版本库
1、auto_route-3.2.1 暂时有误，不能更新

# 多色彩图标
https://github.com/iconfont-cli/flutter-iconfont-cli
# 重新生成图标：
# 没有安装插件，需要先安装全局插件（npm install flutter-iconfont-cli -g）
1、iconfont官网，切换选项到Symbol，更新并拷贝最新的js文件地址
2、粘贴到iconfont.json文件内对应位置
3、执行命令：npx iconfont-flutter
# 生成app启动图标
flutter pub run flutter_launcher_icons:main


# 生成ios
手动修改Podfile文件：  

platform :ios, '11.0'

# 关于构建模式
编译选项（build）有：debug、release。影响源码编译模式，如：是否剔除调试符号。
开发环境 (env)有：develop、staging、production。影响最终APP的运行环境，链接正式服还是测试服，正式包名还是测试包名。
Profile构建时，都会使用debug模式编译，再根据env决定分析那个环境。

## Android Studio 的 Configurations说明
Android Studio下根据env分别生成了Configuration，这里不同的Configuration不仅指定了env，
还隐藏了build的配置，以及匹配iOS、Android端的多环境
develop：debug(build) | Debug-develop(ios project configuration) | DevelopDebug(android productFlavors+buildTypes)
staging：debug | Debug-staging | StagingDebug
production：release | Release-production | ProductionRelease