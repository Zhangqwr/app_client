import 'package:auto_route/annotations.dart';
import 'package:cs2go_app/pages/browser/listeners/compositing_listener.dart';
import 'package:cs2go_app/pages/browser/listeners/document_title_fetcher.dart';
import 'package:cs2go_app/pages/browser/listeners/user_agent_modifier.dart';
import 'package:cs2go_app/pages/browser/widgets/app_version_provider.dart';
import 'package:cs2go_app/pages/browser/widgets/browser_dependency_provider.dart';
import 'package:cs2go_app/pages/browser/widgets/browser_widget.dart';
import 'package:cs2go_app/pages/stocks/mixins/appbar_builder.dart';
import 'package:flutter/material.dart';

class BrowserPage extends StatefulWidget with AppbarBuilder {
  const BrowserPage({
    Key? key,
    @PathParam('url') required this.url,
    this.title,
    this.useDocumentTitle = false,
  }) : super(key: key);

  /// 加载的地址
  final String url;

  /// 标题。
  final String? title;

  /// 是否使用网页标题。开启后，会覆盖 [title]。默认false
  final bool useDocumentTitle;

  @override
  State<BrowserPage> createState() => _BrowserPageState();
}

class _BrowserPageState extends State<BrowserPage> {
  late final listener = CompositingListener([
    UserAgentModifier(),
    if (widget.useDocumentTitle) DocumentTitleFetcher(_updateTitle),
  ]);

  String? _title;
  _updateTitle(String title) {
    setState(() {
      _title = title;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.buildAppbar(context, _title ?? widget.title),
      body: BrowserWidget(
        url: widget.url,
        listener: listener,
        dependencyProvider: BrowserDependencyProvider.chain([
          AppVersionProvider(),
        ]),
      ),
    );
  }
}
