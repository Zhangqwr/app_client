import 'dart:convert';

import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/pages/market/model/goods_level_first.dart';
import 'package:flutter/material.dart';

import 'flutter_log.dart';

class LoadLocalJsonFile {
  const LoadLocalJsonFile();

  /// 获取武器分类数据
  static Future<List<GoodsLevelFirst>> loadGoodsList(
      BuildContext currentContext) async {
    // 获取武器json元数据
    final goodsTypeJson = await DefaultAssetBundle.of(currentContext)
        .loadString(const $AssetJsonGen().goodsType);

    return Future(() {
      // 一级武器列表（json对象）
      // final firstGoodsList = [];
      // 二级武器列表（json对象）
      // final secondGoodsList = [];
      // 三级武器列表（json对象）
      // final thirdGoodsList = [];

      // 类型
      final jsonObj = json.decode(goodsTypeJson);
      for (final goodsLevelItem in jsonObj) {
        // 筛选一级武器分类
        if (goodsLevelItem["level"] == 1) {
          // firstGoodsList.addAll(goodsLevelItem["list"]);
        }
        // 筛选二级武器分类
        else if (goodsLevelItem["level"] == 2) {
          // secondGoodsList.addAll(goodsLevelItem["list"]);
        }
        // 筛选三级武器分类
        else if (goodsLevelItem["level"] == 3) {
          // thirdGoodsList.addAll(goodsLevelItem["list"]);
        }
      }

      // 初始化一级分类Model
      List<GoodsLevelFirst> resultFirstModels = [];

      try {
        List<dynamic> jsonObjList = jsonObj as List;
        resultFirstModels = getGoodsLevelFirstList(jsonObj);
      } catch (e) {
        Flog('武器类型解析报错 $e', mode: FLogMode.error);
      }

      // 根据一级分类id筛选对应的二级分类数据
      // for (final firstLevelItem in resultFirstModels) {
      //   final firstLevelId = firstLevelItem.id;
      //   for (final secondLevelData in secondGoodsList) {
      //     final first_id = secondLevelData["first_id"];
      //     final second_list = secondLevelData["list"];
      //     if (first_id is int && second_list is List) {
      //       if (first_id == firstLevelId) {
      //         final resultModels = getGoodsLevelSecondList(second_list);
      //         // 处理全部类型的名称
      //         resultModels.forEach((element) {
      //           if (element.id == 0) {
      //             element.privacy_name = firstLevelItem.name;
      //           }
      //         });
      //         firstLevelItem.list = resultModels;
      //         break;
      //       }
      //     }
      //   }
      // }
      //
      // // 根据二级分类id筛选对应的三级分类数据
      // for (final firstLevelItem in resultFirstModels) {
      //   if (firstLevelItem.list != null) {
      //     for (final secondLevelItem in firstLevelItem.list!) {
      //       final secondLevelId = secondLevelItem.id;
      //       for (final thirdLevelData in thirdGoodsList) {
      //         final second_id = thirdLevelData["second_id"];
      //         final third_list = thirdLevelData["list"];
      //         if (second_id is int && third_list is List) {
      //           if (second_id == secondLevelId) {
      //             final resultModels = getGoodsLevelThirdList(third_list);
      //             secondLevelItem.list = resultModels;
      //             break;
      //           }
      //         }
      //       }
      //     }
      //   }
      // }
      return resultFirstModels;
    });

    // final resultGoodsFilterList = [];
    // final firstGoodsList = [];
    // final secondGoodsList = [];
    //
    // // 类型
    // final jsonObj = json.decode(goodsTypeJson);
    // for (final goodsLevelItem in jsonObj) {
    //   // 筛选一级武器分类
    //   if (goodsLevelItem["level"] == 1) {
    //     firstGoodsList.addAll(goodsLevelItem["list"]);
    //     break;
    //   }
    //   // 筛选二级武器分类
    //   else if (goodsLevelItem["level"] == 2) {
    //     secondGoodsList.addAll(goodsLevelItem["list"]);
    //     break;
    //   }
    // }
    //
    // // 遍历一级武器分类，填充二级分类数据
    // for (final firstLevelItem in firstGoodsList) {
    //
    // }
  }
}
