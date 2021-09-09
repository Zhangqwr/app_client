// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_in_login.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserInLogin extends UserInLogin {
  @override
  final String userName;
  @override
  final String password;

  factory _$UserInLogin([void Function(UserInLoginBuilder)? updates]) =>
      (new UserInLoginBuilder()..update(updates)).build();

  _$UserInLogin._({required this.userName, required this.password})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(userName, 'UserInLogin', 'userName');
    BuiltValueNullFieldError.checkNotNull(password, 'UserInLogin', 'password');
  }

  @override
  UserInLogin rebuild(void Function(UserInLoginBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserInLoginBuilder toBuilder() => new UserInLoginBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserInLogin &&
        userName == other.userName &&
        password == other.password;
  }

  @override
  int get hashCode {
    return $jf($jc($jc(0, userName.hashCode), password.hashCode));
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper('UserInLogin')
          ..add('userName', userName)
          ..add('password', password))
        .toString();
  }
}

class UserInLoginBuilder implements Builder<UserInLogin, UserInLoginBuilder> {
  _$UserInLogin? _$v;

  String? _userName;
  String? get userName => _$this._userName;
  set userName(String? userName) => _$this._userName = userName;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  UserInLoginBuilder() {
    UserInLogin._defaults(this);
  }

  UserInLoginBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _userName = $v.userName;
      _password = $v.password;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserInLogin other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$UserInLogin;
  }

  @override
  void update(void Function(UserInLoginBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  _$UserInLogin build() {
    final _$result = _$v ??
        new _$UserInLogin._(
            userName: BuiltValueNullFieldError.checkNotNull(
                userName, 'UserInLogin', 'userName'),
            password: BuiltValueNullFieldError.checkNotNull(
                password, 'UserInLogin', 'password'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: always_put_control_body_on_new_line,always_specify_types,annotate_overrides,avoid_annotating_with_dynamic,avoid_as,avoid_catches_without_on_clauses,avoid_returning_this,deprecated_member_use_from_same_package,lines_longer_than_80_chars,omit_local_variable_types,prefer_expression_function_bodies,sort_constructors_first,test_types_in_equals,unnecessary_const,unnecessary_new
