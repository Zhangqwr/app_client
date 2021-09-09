// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pack_account.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PackAccount extends PackAccount {
  @override
  final int? code;
  @override
  final String? msg;
  @override
  final Account? data;

  factory _$PackAccount([void Function(PackAccountBuilder)? updates]) =>
      (new PackAccountBuilder()..update(updates)).build();

  _$PackAccount._({this.code, this.msg, this.data}) : super._();

  @override
  PackAccount rebuild(void Function(PackAccountBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PackAccountBuilder toBuilder() => new PackAccountBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PackAccount &&
        code == other.code &&
        msg == other.msg &&
        data == other.data;
  }

  @override
  int get hashCode {
    return $jf($jc($jc($jc(0, code.hashCode), msg.hashCode), data.hashCode));
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper('PackAccount')
          ..add('code', code)
          ..add('msg', msg)
          ..add('data', data))
        .toString();
  }
}

class PackAccountBuilder implements Builder<PackAccount, PackAccountBuilder> {
  _$PackAccount? _$v;

  int? _code;
  int? get code => _$this._code;
  set code(int? code) => _$this._code = code;

  String? _msg;
  String? get msg => _$this._msg;
  set msg(String? msg) => _$this._msg = msg;

  AccountBuilder? _data;
  AccountBuilder get data => _$this._data ??= new AccountBuilder();
  set data(AccountBuilder? data) => _$this._data = data;

  PackAccountBuilder() {
    PackAccount._defaults(this);
  }

  PackAccountBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _msg = $v.msg;
      _data = $v.data?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PackAccount other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$PackAccount;
  }

  @override
  void update(void Function(PackAccountBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  _$PackAccount build() {
    _$PackAccount _$result;
    try {
      _$result = _$v ??
          new _$PackAccount._(code: code, msg: msg, data: _data?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        _data?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            'PackAccount', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: always_put_control_body_on_new_line,always_specify_types,annotate_overrides,avoid_annotating_with_dynamic,avoid_as,avoid_catches_without_on_clauses,avoid_returning_this,deprecated_member_use_from_same_package,lines_longer_than_80_chars,omit_local_variable_types,prefer_expression_function_bodies,sort_constructors_first,test_types_in_equals,unnecessary_const,unnecessary_new
