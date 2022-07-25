import 'package:flutter/material.dart';

extension Extension on TextEditingValue {
  bool isDeletingFrom(TextEditingValue oldValue) {
    return text.length < oldValue.text.length;
  }
}
