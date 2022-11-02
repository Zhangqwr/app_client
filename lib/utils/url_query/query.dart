import 'package:cs2go_app/utils/url_query/query_item.dart';

class URLQueryResolver {
  static resolve(String urlString) {
    final url = Uri.parse(urlString);
    if (url.queryParameters.isEmpty) {
      return;
    }
    url.queryParameters.keys
        .where(
          (element) =>
              url.queryParameters[element] != null &&
              url.queryParameters[element]!.isEmpty,
        )
        .map((e) => QueryItem(e, url.queryParameters[e]!))
        .forEach((e) => e.save());
  }
}
