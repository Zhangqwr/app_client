import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget iconTextButton(String imgpath,String text,VoidCallback press) {
  return Container(
    width: 60,
    height: 100,
    decoration: BoxDecoration(
      color: Colors.white,
      image: DecorationImage(
        image: AssetImage(imgpath),
        fit: BoxFit.fill
      ),
    ),
    alignment: Alignment.center,

    child: MaterialButton(

      child: Text(text),
      color: Colors.transparent, onPressed: press,
      ),
  );
}