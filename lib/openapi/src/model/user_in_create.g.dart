// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_in_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserInCreate extends UserInCreate {
  @override
  final String phone;
  @override
  final String verify;

  factory _$UserInCreate([void Function(UserInCreateBuilder)? updates]) =>
      (new UserInCreateBuilder()..update(updates)).build();

  _$UserInCreate._({required this.phone, required this.verify}) : super._() {
    BuiltValueNullFieldError.checkNotNull(phone, 'UserInCreate', 'phone');
    BuiltValueNullFieldError.checkNotNull(verify, 'UserInCreate', 'verify');
  }

  @override
  UserInCreate rebuild(void Function(UserInCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserInCreateBuilder toBuilder() => new UserInCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserInCreate &&
        phone == other.phone &&
        verify == other.verify;
  }

  @override
  int get hashCode {
    return $jf($jc($jc(0, phone.hashCode), verify.hashCode));
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper('UserInCreate')
          ..add('phone', phone)
          ..add('verify', verify))
        .toString();
  }
}

class UserInCreateBuilder
    implements Builder<UserInCreate, UserInCreateBuilder> {
  _$UserInCreate? _$v;

  String? _phone;
  String? get phone => _$this._phone;
  set phone(String? phone) => _$this._phone = phone;

  String? _verify;
  String? get verify => _$this._verify;
  set verify(String? verify) => _$this._verify = verify;

  UserInCreateBuilder() {
    UserInCreate._defaults(this);
  }

  UserInCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _phone = $v.phone;
      _verify = $v.verify;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserInCreate other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$UserInCreate;
  }

  @override
  void update(void Function(UserInCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  _$UserInCreate build() {
    final _$result = _$v ??
        new _$UserInCreate._(
            phone: BuiltValueNullFieldError.checkNotNull(
                phone, 'UserInCreate', 'phone'),
            verify: BuiltValueNullFieldError.checkNotNull(
                verify, 'UserInCreate', 'verify'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: always_put_control_body_on_new_line,always_specify_types,annotate_overrides,avoid_annotating_with_dynamic,avoid_as,avoid_catches_without_on_clauses,avoid_returning_this,deprecated_member_use_from_same_package,lines_longer_than_80_chars,omit_local_variable_types,prefer_expression_function_bodies,sort_constructors_first,test_types_in_equals,unnecessary_const,unnecessary_new
