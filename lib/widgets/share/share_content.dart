typedef ShareContentProvider = ShareContent Function();

class ShareContent {
  final String? title;
  final String? url;

  /// 分享按钮所在页面对应的路由path
  final String? current;

  ShareContent({this.title, this.url, this.current});
}
