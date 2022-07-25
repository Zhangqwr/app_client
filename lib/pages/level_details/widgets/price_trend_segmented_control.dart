import 'package:cs2go_app/constants/colors.dart';
import 'package:cs2go_app/pages/level_details/widgets/transaction_history.dart';
import 'package:cs2go_app/utils/widget_utils.dart';
import 'package:flutter/material.dart';

/// 价格走势顶部切换菜单
class PriceTrendSegmentedControl extends StatefulWidget {
  const PriceTrendSegmentedControl({Key? key, required this.changeBack})
      : super(key: key);
  final void Function(bool selectedRight) changeBack;

  @override
  _PriceTrendSegmentedControlState createState() =>
      _PriceTrendSegmentedControlState();
}

class _PriceTrendSegmentedControlState
    extends State<PriceTrendSegmentedControl> {
  late TransactionHistoryModel _model;
  final Alignment start = Alignment.bottomLeft;
  final Alignment end = Alignment.bottomRight;

  final ThemeData selectedTheme = ThemeData(
      textTheme: TextTheme(
          headline1: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.normal)));
  final ThemeData normalTheme = ThemeData(
      textTheme: TextTheme(
          headline1: TextStyle(
              color: Colors.black,
              fontSize: 12,
              fontWeight: FontWeight.normal)));

  ThemeData? menuLeftTitleTheme;
  ThemeData? menuRightTitleTheme;

  Alignment? _alignment;

  bool selectedRight = false;

  @override
  void initState() {
    super.initState();

    _alignment = start;
    menuLeftTitleTheme = selectedTheme;
    menuRightTitleTheme = normalTheme;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Container(
              decoration: BoxDecoration(
                color: AppColors.fromHex('#EEEEEE'),
                borderRadius: BorderRadius.circular(6),
              ),
              padding: EdgeInsets.all(2),
              child: Container(
                width: 64 * 2,
                child: Stack(
                  children: [
                    AnimatedAlign(
                      duration: Duration(milliseconds: 250),
                      curve: Curves.fastOutSlowIn,
                      alignment: _alignment ?? start,
                      child: Container(
                        height: 25,
                        width: 64,
                        decoration: BoxDecoration(
                          gradient: getCommonGradient(),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 25,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 1,
                            child: AnimatedTheme(
                              duration: Duration(milliseconds: 250),
                              data: menuLeftTitleTheme ?? normalTheme,
                              curve: Curves.fastOutSlowIn,
                              child: InkWell(
                                onTap: () {
                                  selectRightMenu(false);
                                },
                                child: MenuTitleItem(
                                  title: "CS2GO",
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: AnimatedTheme(
                              duration: Duration(milliseconds: 250),
                              data: menuRightTitleTheme ?? normalTheme,
                              curve: Curves.fastOutSlowIn,
                              child: InkWell(
                                onTap: () {
                                  selectRightMenu(true);
                                },
                                child: MenuTitleItem(
                                  title: "Stream",
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              )),
        ],
      ),
    );
  }

  void selectRightMenu(bool right) {
    if (selectedRight == right) {
      return;
    }
    selectedRight = right;
    widget.changeBack(selectedRight);
    setState(() {
      _alignment = right ? end : start;
      menuRightTitleTheme = right ? selectedTheme : normalTheme;
      menuLeftTitleTheme = right ? normalTheme : selectedTheme;
    });
  }
}

class MenuTitleItem extends StatelessWidget {
  final String title;

  const MenuTitleItem({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Text(
        title,
        style: Theme.of(context).textTheme.headline1,
      ),
    );
  }
}
