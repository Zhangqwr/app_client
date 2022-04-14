part of app_dialog;

class AppDialogAction extends StatefulWidget {
  /// 按钮显示的静态文字
  final String title;

  /// 文字颜色
  final Color titleColor;

  /// 背景色
  final Color backgroundColor;

  /// 渐变背景。优先级高于 [backgroundColor]
  final Gradient? backgroundGradient;

  final Color? borderColor;

  /// 点击回调
  final VoidCallback? onTap;

  /// 动态控制是否可用
  final BehaviorSubject<bool>? enabled;

  /// 动态标题。优先级高于[title]
  final BehaviorSubject<String>? dynamicTitle;

  /// 动态内容。若动态标题不满足需求，可以使用。优先级高于[dynamicTitle]
  final BehaviorSubject<Widget>? dynamicContent;

  const AppDialogAction({
    Key? key,
    required this.title,
    required this.titleColor,
    required this.backgroundColor,
    this.borderColor,
    this.onTap,
    this.enabled,
    this.dynamicTitle,
    this.dynamicContent,
    this.backgroundGradient,
  }) : super(key: key);

  /// 创建黄色底的"确认"样式
  static AppDialogAction confirm({
    Key? key,
    String? title,
    VoidCallback? onTap,
    BehaviorSubject<bool>? enabled,
    BehaviorSubject<String>? dynamicTitle,
    BehaviorSubject<Widget>? dynamicContent,
  }) {
    return AppDialogAction(
      key: key,
      title: title ?? S.current.commonBtnTitleSure,
      titleColor: const Color(0xFFFFFFFF),
      backgroundColor: const Color(0xFFFEC030),
      backgroundGradient: primaryGradient,
      onTap: onTap,
      enabled: enabled,
      dynamicTitle: dynamicTitle,
      dynamicContent: dynamicContent,
    );
  }

  /// 创建灰色底的"取消"样式
  static AppDialogAction cancel({
    Key? key,
    String? title,
    VoidCallback? onTap,
    BehaviorSubject<bool>? enabled,
    BehaviorSubject<String>? dynamicTitle,
    BehaviorSubject<Widget>? dynamicContent,
  }) {
    return AppDialogAction(
      key: key,
      title: title ?? S.current.commonBtnTitleCancel,
      titleColor: AppColors.color666,
      backgroundColor: const Color(0xFFF1F2F2),
      onTap: onTap,
      enabled: enabled,
      dynamicTitle: dynamicTitle,
      dynamicContent: dynamicContent,
    );
  }

  /// 创建黄色边框类型的
  static AppDialogAction border({
    Key? key,
    required String title,
    Color borderColor = AppColors.primaryYellow,
    VoidCallback? onTap,
    BehaviorSubject<bool>? enabled,
    BehaviorSubject<String>? dynamicTitle,
    BehaviorSubject<Widget>? dynamicContent,
  }) {
    return AppDialogAction(
      key: key,
      title: title,
      borderColor: borderColor,
      titleColor: AppColors.primaryYellow,
      backgroundColor: Colors.white,
      onTap: onTap,
      enabled: enabled,
      dynamicTitle: dynamicTitle,
      dynamicContent: dynamicContent,
    );
  }

  @override
  _AppDialogActionState createState() => _AppDialogActionState();

  /// 创建默认的确认组件
  static Widget buildConfirmWidget({
    String? title,
    Color color = Colors.white,
  }) {
    return Text(
      title ?? S.current.commonBtnTitleSure,
      style: TextStyle(
        color: color,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  /// 创建默认的加载视图
  static Widget buildLoadingWidget({
    Color color = Colors.white,
  }) {
    return SizedBox(
      width: 21,
      height: 21,
      child: CircularProgressIndicator(
        color: color,
        strokeWidth: 2,
      ),
    );
  }
}

class _AppDialogActionState extends State<AppDialogAction> {
  StreamSubscription<bool>? _enabledToken;

  bool get _enabled => widget.enabled?.value ?? true;

  StreamSubscription<String>? _titleToken;

  String get _title => widget.dynamicTitle?.value ?? widget.title;

  StreamSubscription<Widget>? _contentToken;

  Widget get _contentWidget =>
      widget.dynamicContent?.value ??
      AppDialogAction.buildConfirmWidget(
          title: _title, color: widget.titleColor);

  @override
  void initState() {
    super.initState();
    _updateListeners();
  }

  _updateListeners() {
    _enabledToken?.cancel();
    _enabledToken = widget.enabled?.listen((event) {
      setState(() {});
    });

    _titleToken?.cancel();
    _titleToken = widget.dynamicTitle?.listen((value) {
      setState(() {});
    });

    _contentToken?.cancel();
    _contentToken = widget.dynamicContent?.listen((value) {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _enabledToken?.cancel();
    _titleToken?.cancel();
    _contentToken?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ret = Container(
      height: 38,
      decoration: BoxDecoration(
        color:
            widget.backgroundGradient == null ? widget.backgroundColor : null,
        borderRadius: const BorderRadius.all(
          Radius.circular(4),
        ),
        gradient: widget.backgroundGradient,
        border: widget.borderColor != null
            ? Border.all(
                color: widget.borderColor!,
                width: 1,
              )
            : null,
      ),
      child: Center(
        child: _contentWidget,
      ),
    );
    if (_enabled) {
      return CupertinoButton(
        onPressed: debounce(widget.onTap),
        child: ret,
        padding: EdgeInsets.zero,
      );
    }
    return Opacity(
      opacity: 0.5,
      child: ret,
    );
  }
}
