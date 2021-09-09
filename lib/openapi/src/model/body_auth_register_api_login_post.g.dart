// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_auth_register_api_login_post.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BodyAuthRegisterApiLoginPost extends BodyAuthRegisterApiLoginPost {
  @override
  final UserInCreate user;

  factory _$BodyAuthRegisterApiLoginPost(
          [void Function(BodyAuthRegisterApiLoginPostBuilder)? updates]) =>
      (new BodyAuthRegisterApiLoginPostBuilder()..update(updates)).build();

  _$BodyAuthRegisterApiLoginPost._({required this.user}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        user, 'BodyAuthRegisterApiLoginPost', 'user');
  }

  @override
  BodyAuthRegisterApiLoginPost rebuild(
          void Function(BodyAuthRegisterApiLoginPostBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BodyAuthRegisterApiLoginPostBuilder toBuilder() =>
      new BodyAuthRegisterApiLoginPostBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BodyAuthRegisterApiLoginPost && user == other.user;
  }

  @override
  int get hashCode {
    return $jf($jc(0, user.hashCode));
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper('BodyAuthRegisterApiLoginPost')
          ..add('user', user))
        .toString();
  }
}

class BodyAuthRegisterApiLoginPostBuilder
    implements
        Builder<BodyAuthRegisterApiLoginPost,
            BodyAuthRegisterApiLoginPostBuilder> {
  _$BodyAuthRegisterApiLoginPost? _$v;

  UserInCreateBuilder? _user;
  UserInCreateBuilder get user => _$this._user ??= new UserInCreateBuilder();
  set user(UserInCreateBuilder? user) => _$this._user = user;

  BodyAuthRegisterApiLoginPostBuilder() {
    BodyAuthRegisterApiLoginPost._defaults(this);
  }

  BodyAuthRegisterApiLoginPostBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _user = $v.user.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BodyAuthRegisterApiLoginPost other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$BodyAuthRegisterApiLoginPost;
  }

  @override
  void update(void Function(BodyAuthRegisterApiLoginPostBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  _$BodyAuthRegisterApiLoginPost build() {
    _$BodyAuthRegisterApiLoginPost _$result;
    try {
      _$result =
          _$v ?? new _$BodyAuthRegisterApiLoginPost._(user: user.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        user.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            'BodyAuthRegisterApiLoginPost', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: always_put_control_body_on_new_line,always_specify_types,annotate_overrides,avoid_annotating_with_dynamic,avoid_as,avoid_catches_without_on_clauses,avoid_returning_this,deprecated_member_use_from_same_package,lines_longer_than_80_chars,omit_local_variable_types,prefer_expression_function_bodies,sort_constructors_first,test_types_in_equals,unnecessary_const,unnecessary_new
