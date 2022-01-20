import 'package:cs2go_app/constants/colors.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  final String placeholderText;
  SearchPage({Key? key, this.placeholderText = "请输入饰品名称"}) : super(key: key);

  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage>
    with AutomaticKeepAliveClientMixin {
  @override
  void initState() {
    super.initState();
  }

  @override
  // ignore: must_call_super
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: Container(
              height: 37,
              padding: EdgeInsets.only(left: 10),
              decoration: new BoxDecoration(
                color: Colours.appBar_textColor,
                borderRadius: new BorderRadius.circular((17.0)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search_sharp,
                    color: Colours.inputIconColor,
                  ),
                  Container(
                    padding: EdgeInsets.only(left: 6),
                    child: Text(
                      widget.placeholderText,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colours.inputPlaceholderColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
