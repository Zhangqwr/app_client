part of 'index_theme.dart';

final ThemeData themeCustom = ThemeData(
  // 亮度
  brightness: Brightness.light,
  // 主题色
  primarySwatch: createMaterialColor(Color(0xFFFFFFFF)),
  // primaryColor: Colors.white,
  // Scaffold背景色
  scaffoldBackgroundColor: Colors.transparent,
  // TabBar主题
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: AppColors.barBackground,
  ),
  appBarTheme: AppBarTheme(
    systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.dark,
    ),
    elevation:1,
  ),
  textSelectionTheme:TextSelectionThemeData(
    cursorColor: Colours.dark_text
  )
);
