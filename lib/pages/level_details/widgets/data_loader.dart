import 'dart:async';

import 'package:cs2go_app/pages/level_details/widgets/datum.dart';

Future<List<Datum>> loadStockData() async {
  final List<Map<String, dynamic>> data = [
    {
      "date": "2018-01-02",
      "open": 170.16,
      "high": 172.3,
      "low": 169.26,
      "close": 172.26,
      "adjusted_close": 167.1997,
      "volume": 25555934
    },
    {
      "date": "2018-01-03",
      "open": 172.53,
      "high": 174.55,
      "low": 171.96,
      "close": 172.23,
      "adjusted_close": 167.1707,
      "volume": 29517899
    },
    {
      "date": "2018-01-04",
      "open": 172.54,
      "high": 173.47,
      "low": 172.08,
      "close": 173.03,
      "adjusted_close": 167.9473,
      "volume": 22434597
    },
    {
      "date": "2018-01-05",
      "open": 173.44,
      "high": 175.37,
      "low": 173.05,
      "close": 175,
      "adjusted_close": 169.8593,
      "volume": 23660018
    },
    {
      "date": "2018-01-08",
      "open": 174.35,
      "high": 175.61,
      "low": 173.93,
      "close": 174.35,
      "adjusted_close": 169.2286,
      "volume": 20567766
    },
    {
      "date": "2018-01-09",
      "open": 174.55,
      "high": 175.06,
      "low": 173.41,
      "close": 174.33,
      "adjusted_close": 169.2091,
      "volume": 21583997
    },
    {
      "date": "2018-01-10",
      "open": 173.16,
      "high": 174.3,
      "low": 173,
      "close": 174.29,
      "adjusted_close": 169.1703,
      "volume": 23959895
    },
    {
      "date": "2018-01-11",
      "open": 174.59,
      "high": 175.4886,
      "low": 174.49,
      "close": 175.28,
      "adjusted_close": 170.1313,
      "volume": 18667729
    },
    {
      "date": "2018-01-12",
      "open": 176.18,
      "high": 177.36,
      "low": 175.65,
      "close": 177.09,
      "adjusted_close": 171.888,
      "volume": 25418080
    },
    {
      "date": "2018-01-16",
      "open": 177.9,
      "high": 179.39,
      "low": 176.14,
      "close": 176.19,
      "adjusted_close": 171.0145,
      "volume": 29565947
    },
    {
      "date": "2018-01-17",
      "open": 176.15,
      "high": 179.25,
      "low": 175.07,
      "close": 179.1,
      "adjusted_close": 173.8389,
      "volume": 34386836
    },
    {
      "date": "2018-01-18",
      "open": 179.37,
      "high": 180.1,
      "low": 178.25,
      "close": 179.26,
      "adjusted_close": 173.9943,
      "volume": 31193352
    },
    {
      "date": "2018-01-19",
      "open": 178.61,
      "high": 179.58,
      "low": 177.41,
      "close": 178.46,
      "adjusted_close": 173.2177,
      "volume": 32425067
    },
    {
      "date": "2018-01-22",
      "open": 177.3,
      "high": 177.78,
      "low": 176.6016,
      "close": 177,
      "adjusted_close": 171.8008,
      "volume": 27108551
    },
    {
      "date": "2018-01-23",
      "open": 177.3,
      "high": 179.44,
      "low": 176.82,
      "close": 177.04,
      "adjusted_close": 171.8394,
      "volume": 32689146
    },
    {
      "date": "2018-01-24",
      "open": 177.25,
      "high": 177.3,
      "low": 173.2,
      "close": 174.22,
      "adjusted_close": 169.1024,
      "volume": 51105090
    },
    {
      "date": "2018-01-25",
      "open": 174.505,
      "high": 174.95,
      "low": 170.53,
      "close": 171.11,
      "adjusted_close": 166.0838,
      "volume": 41529004
    },
    {
      "date": "2018-01-26",
      "open": 172,
      "high": 172,
      "low": 170.06,
      "close": 171.51,
      "adjusted_close": 166.472,
      "volume": 39143011
    },
    {
      "date": "2018-01-29",
      "open": 170.16,
      "high": 170.16,
      "low": 167.07,
      "close": 167.96,
      "adjusted_close": 163.026,
      "volume": 50640406
    },
    {
      "date": "2018-01-30",
      "open": 165.525,
      "high": 167.37,
      "low": 164.7,
      "close": 166.97,
      "adjusted_close": 162.0652,
      "volume": 46048185
    },
    {
      "date": "2018-01-31",
      "open": 166.87,
      "high": 168.4417,
      "low": 166.5,
      "close": 167.43,
      "adjusted_close": 162.5119,
      "volume": 32478930
    },
  ];
  return data.map((json) => Datum.fromJson(json)).toList();
}
