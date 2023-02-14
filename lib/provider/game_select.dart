import 'package:cs2go_app/gen/assets.gen.dart';
import 'package:cs2go_app/models/steam_game.dart';
import 'package:cs2go_app/utils/local_storage.dart';
import 'package:flutter/material.dart';

final gameCSGO =
    SteamGame(730, "csgo", "CSGO", Assets.images.steamGame.csgo.path);
final gameDOTA2 =
    SteamGame(570, "dota2", "DOTA 2", Assets.images.steamGame.dota2.path);

class GameSelectStore extends ChangeNotifier {
  // 当前所支持的游戏
  List<SteamGame> supportGames = [gameCSGO, gameDOTA2];
  // 当前选中的游戏
  SteamGame currentGame = gameCSGO;

  // 初始化一些固定信息
  static Future<void> initialize() async {
    defaultGameSelectStore.updateCurrentGame();
  }

  /// 更新当前选中的游戏（如果id为null，代表更新当前选中的游戏）
  /// id 要切换的游戏id
  updateCurrentGame({num? id}) async {
    final lastedGameId = this.currentGame.id;
    if (id != null) {
      this.supportGames.forEach((element) {
        if (element.id == id) {
          this.currentGame = element;
        }
      });
    } else {
      final savedGameValue =
          await LocalStorage.getString(LocalStorage.keySteamGame);
      if (savedGameValue != null) {
        this.supportGames.forEach((element) {
          if (element.id.toString() == savedGameValue) {
            this.currentGame = element;
          }
        });
      }
    }
    LocalStorage.saveString(
        LocalStorage.keySteamGame, this.currentGame.id.toString());
    final allowReset = lastedGameId != this.currentGame.id;
    if (allowReset) {
      notifyListeners();
    }
  }
}

late final GameSelectStore defaultGameSelectStore = GameSelectStore();
