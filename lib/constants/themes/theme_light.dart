part of 'index_theme.dart';

final ThemeData lightThemeData = ThemeData(
  // 亮度
  brightness: Brightness.light,
  // 主题色
  primarySwatch: createMaterialColor(const Color(0xFFFFFFFF)),
  // primaryColor: Colors.white,
  // Scaffold背景色
  scaffoldBackgroundColor: AppColors.mainBackground,
  // 去除点击时的水波纹效果
  splashColor: Colors.transparent,
  highlightColor: Colors.transparent,
  // TabBar主题
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: AppColors.barBackground,
  ),
  appBarTheme: AppBarTheme(
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    titleTextStyle: TextStyle(
      fontSize: 17,
      color: AppColors.fromHex('#1A1C2C'),
      fontWeight: FontWeight.w700,
    ),
    elevation: 0, // 导航栏底部阴影
    toolbarHeight: 44.0,
  ),
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: AppColors.darkText,
  ),
);
