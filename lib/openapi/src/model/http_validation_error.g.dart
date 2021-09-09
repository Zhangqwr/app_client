// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'http_validation_error.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HTTPValidationError extends HTTPValidationError {
  @override
  final BuiltList<ValidationError>? errors;

  factory _$HTTPValidationError(
          [void Function(HTTPValidationErrorBuilder)? updates]) =>
      (new HTTPValidationErrorBuilder()..update(updates)).build();

  _$HTTPValidationError._({this.errors}) : super._();

  @override
  HTTPValidationError rebuild(
          void Function(HTTPValidationErrorBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HTTPValidationErrorBuilder toBuilder() =>
      new HTTPValidationErrorBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HTTPValidationError && errors == other.errors;
  }

  @override
  int get hashCode {
    return $jf($jc(0, errors.hashCode));
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper('HTTPValidationError')
          ..add('errors', errors))
        .toString();
  }
}

class HTTPValidationErrorBuilder
    implements Builder<HTTPValidationError, HTTPValidationErrorBuilder> {
  _$HTTPValidationError? _$v;

  ListBuilder<ValidationError>? _errors;
  ListBuilder<ValidationError> get errors =>
      _$this._errors ??= new ListBuilder<ValidationError>();
  set errors(ListBuilder<ValidationError>? errors) => _$this._errors = errors;

  HTTPValidationErrorBuilder() {
    HTTPValidationError._defaults(this);
  }

  HTTPValidationErrorBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _errors = $v.errors?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HTTPValidationError other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$HTTPValidationError;
  }

  @override
  void update(void Function(HTTPValidationErrorBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  _$HTTPValidationError build() {
    _$HTTPValidationError _$result;
    try {
      _$result = _$v ?? new _$HTTPValidationError._(errors: _errors?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'errors';
        _errors?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            'HTTPValidationError', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: always_put_control_body_on_new_line,always_specify_types,annotate_overrides,avoid_annotating_with_dynamic,avoid_as,avoid_catches_without_on_clauses,avoid_returning_this,deprecated_member_use_from_same_package,lines_longer_than_80_chars,omit_local_variable_types,prefer_expression_function_bodies,sort_constructors_first,test_types_in_equals,unnecessary_const,unnecessary_new
