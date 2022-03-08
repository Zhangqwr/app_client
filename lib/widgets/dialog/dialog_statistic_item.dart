part of app_dialog;

/// 左边标题，右边详情的统计条目
class AppDialogStatisticItem extends StatelessWidget {
  const AppDialogStatisticItem(
      {Key? key, required this.title, required this.detail})
      : super(key: key);

  /// 标题。支持 {} 高亮
  final String title;

  /// 内容。支持 {} 高亮
  final String detail;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        RichText(
          text: TextSpan(
            children: title.toRichTextChildren(),
          ),
        ),
        const Spacer(),
        RichText(
          text: TextSpan(
            children: detail.toRichTextChildren(),
          ),
        ),
      ],
    );
  }
}
