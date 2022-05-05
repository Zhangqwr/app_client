import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

extension Format on DateTime {
  String get formattedByYYYYMMDD {
    return DateFormat('yyyy-MM-dd').format(toLocal());
  }

  String get formattedByYYYYMMDDHHMM {
    return DateFormat('yyyy-MM-dd HH:mm').format(toLocal());
  }

  String get formattedByYYYYMMDDHHMMSS {
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(toLocal());
  }

  String get formattedDotByYYYYMDDHHMMSS {
    return DateFormat('yyyy.MM.dd HH:mm:ss').format(toLocal());
  }

  String get formattedDotByYYYYMDDHHMM {
    return DateFormat('yyyy.MM.dd HH:mm').format(toLocal());
  }
}

extension L on Locale {}
