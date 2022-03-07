/*
自定义错误类型，当前用于初始化页面时抛出错误，区分网络请求报错
 */
class ErrorCustomInit extends Object {
  final String message;

  ErrorCustomInit(this.message);
}
