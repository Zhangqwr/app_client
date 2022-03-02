import 'package:cs2go_app/provider/provider_widget.dart';
import 'package:cs2go_app/provider/view_state_refresh_list_model.dart';
import 'package:cs2go_app/utils/placeholder_utils.dart';
import 'package:cs2go_app/widgets/custom_refresh_header.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

typedef AdaptiveListViewBuilder<Element> = Widget Function(Element model);

class AdaptiveListView<Element,
        ListModel extends ViewStateRefreshListModel<Element>>
    extends StatelessWidget {
  AdaptiveListView({Key? key, required this.model, required this.builder})
      : super(key: key);

  final ListModel model;
  final AdaptiveListViewBuilder<Element> builder;

  @override
  Widget build(BuildContext context) {
    return ProviderWidget<ListModel>(
      model: model,
      onModelReady: (ListModel model) {
        model.initData();
      },
      builder: (BuildContext context, ListModel model, Widget? child) {
        return SmartRefresher(
          controller: model.refreshController,
          header: CustomRefreshHeader(),
          footer: ClassicFooter(loadStyle: LoadStyle.ShowWhenLoading),
          onRefresh: () {
            model.refresh();
          },
          onLoading: () {
            model.loadMore();
          },
          child: _buildContent(context),
        );
      },
    );
  }

  Widget _buildContent(BuildContext context) {
    print(model);
    if (!model.isEmpty) {
      return ListView.separated(
        itemBuilder: (BuildContext context, int index) {
          return builder(model.list[index]);
        },
        separatorBuilder: (BuildContext context, int index) {
          return Divider(height: 1);
        },
        itemCount: model.list.length,
      );
    }
    if (model.isBusy) {
      return showPlaceholderLoading(hidden: model.refreshController.isRefresh);
    }
    if (model.isEmpty) {
      return showPlaceholderEmpty();
    }
    if (model.isError) {
      return showPlaceholderError(
        onTap: () {
          model.refresh();
        },
      );
    }
    return Center(
      child: Text('未知状态'),
    );
  }
}

class AdaptiveListView1<Element,
        ListModel extends ViewStateRefreshListModel<Element>>
    extends StatefulWidget {
  const AdaptiveListView1(
      {Key? key, required this.model, required this.builder})
      : super(key: key);

  final ListModel model;
  final AdaptiveListViewBuilder builder;

  @override
  _AdaptiveListViewState createState() =>
      _AdaptiveListViewState<Element, ListModel>();
}

class _AdaptiveListViewState<Element,
        ListModel extends ViewStateRefreshListModel<Element>>
    extends State<AdaptiveListView1> {
  late RefreshController _controller = RefreshController();
  @override
  Widget build(BuildContext context) {
    return ProviderWidget<ViewStateRefreshListModel<dynamic>>(
      model: widget.model,
      onModelReady: (ViewStateRefreshListModel<dynamic> model) {
        model.initData();
      },
      builder: (BuildContext context, ViewStateRefreshListModel<dynamic> value,
          Widget? child) {
        return SmartRefresher(
          controller: _controller,
          header: CustomRefreshHeader(),
          footer: ClassicFooter(
            loadStyle: LoadStyle.ShowWhenLoading,
          ),
          child: Text('refresh'),
        );
      },
    );
  }
}
