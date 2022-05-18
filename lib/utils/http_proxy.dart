import 'dart:io';

class HTTPProxy extends HttpOverrides {
  final String port;
  final String host;

  HTTPProxy(this.host, this.port);

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      // set proxy
      ..findProxy = (uri) {
        return "PROXY $host:$port;";
      };
  }
}
