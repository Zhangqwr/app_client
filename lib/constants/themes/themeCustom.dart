part of 'index_theme.dart';

final ThemeData themeCustom = ThemeData(
  // 亮度
  brightness: Brightness.light,
  // 主题色
  primarySwatch: createMaterialColor(Color(0xFFFFFFFF)),
  // primaryColor: Colors.white,
  // Scaffold背景色
  scaffoldBackgroundColor: Colors.white,
  // TabBar主题
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: AppColors.barBackground,
  ),
  appBarTheme: AppBarTheme(
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    titleTextStyle: TextStyle(
      fontSize: 16,
      color: Colours.ADColor('#1A1C2C'),
      fontWeight: FontWeight.w500,
    ),
    elevation: 1,
    toolbarHeight: 44.0,
  ),
  textSelectionTheme: TextSelectionThemeData(cursorColor: Colours.dark_text),
);
