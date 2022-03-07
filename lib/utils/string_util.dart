/*
字符串是否有效（有值，并且不为空）
input 输入字符串
*/
bool strIsEffective(String? input) {
  if (input != null && input.isNotEmpty) {
    return true;
  }
  return false;
}
