abstract class PathMap {
  /// 路由 => deeplink
  /// deeplink 生成 https://www.cs2go.com/privates/banner-generator
  static final _map = {
    "": "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22tab%22%2C%22params%22%3A%7B%22tab%22%3A%22root-tabs-home%22%7D%7D",
    "/":
        "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22tab%22%2C%22params%22%3A%7B%22tab%22%3A%22root-tabs-home%22%7D%7D",
    "/market":
        "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22tab%22%2C%22params%22%3A%7B%22tab%22%3A%22root-tabs-mall%22%7D%7D",
    "/market/steam_inventory":
        "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22tab%22%2C%22params%22%3A%7B%22tab%22%3A%22root-tabs-inventory%22%7D%7D",
    "/inventory":
        "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22tab%22%2C%22params%22%3A%7B%22tab%22%3A%22root-tabs-inventory%22%7D%7D",
    "/user":
        "cs2go://www.cs2go.com?args=%7B%22channel%22%3A%22pages%22%2C%22action%22%3A%22tab%22%2C%22params%22%3A%7B%22tab%22%3A%22root-tabs-myself%22%7D%7D",
  };

  static String? resolve(String path) {
    return _map[path];
  }
}
