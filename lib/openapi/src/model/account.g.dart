// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Account extends Account {
  @override
  final int id;
  @override
  final String email;
  @override
  final String? name;
  @override
  final String? steamId;
  @override
  final String? avatarUrl;
  @override
  final String nickName;
  @override
  final String phoneNumber;
  @override
  final String? steamTradeUrl;
  @override
  final String? steamApiKey;
  @override
  final DateTime createTime;
  @override
  final DateTime modifyTime;
  @override
  final bool realNameVerification;

  factory _$Account([void Function(AccountBuilder)? updates]) =>
      (new AccountBuilder()..update(updates)).build();

  _$Account._(
      {required this.id,
      required this.email,
      this.name,
      this.steamId,
      this.avatarUrl,
      required this.nickName,
      required this.phoneNumber,
      this.steamTradeUrl,
      this.steamApiKey,
      required this.createTime,
      required this.modifyTime,
      required this.realNameVerification})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(id, 'Account', 'id');
    BuiltValueNullFieldError.checkNotNull(email, 'Account', 'email');
    BuiltValueNullFieldError.checkNotNull(nickName, 'Account', 'nickName');
    BuiltValueNullFieldError.checkNotNull(
        phoneNumber, 'Account', 'phoneNumber');
    BuiltValueNullFieldError.checkNotNull(createTime, 'Account', 'createTime');
    BuiltValueNullFieldError.checkNotNull(modifyTime, 'Account', 'modifyTime');
    BuiltValueNullFieldError.checkNotNull(
        realNameVerification, 'Account', 'realNameVerification');
  }

  @override
  Account rebuild(void Function(AccountBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountBuilder toBuilder() => new AccountBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Account &&
        id == other.id &&
        email == other.email &&
        name == other.name &&
        steamId == other.steamId &&
        avatarUrl == other.avatarUrl &&
        nickName == other.nickName &&
        phoneNumber == other.phoneNumber &&
        steamTradeUrl == other.steamTradeUrl &&
        steamApiKey == other.steamApiKey &&
        createTime == other.createTime &&
        modifyTime == other.modifyTime &&
        realNameVerification == other.realNameVerification;
  }

  @override
  int get hashCode {
    return $jf($jc(
        $jc(
            $jc(
                $jc(
                    $jc(
                        $jc(
                            $jc(
                                $jc(
                                    $jc(
                                        $jc(
                                            $jc($jc(0, id.hashCode),
                                                email.hashCode),
                                            name.hashCode),
                                        steamId.hashCode),
                                    avatarUrl.hashCode),
                                nickName.hashCode),
                            phoneNumber.hashCode),
                        steamTradeUrl.hashCode),
                    steamApiKey.hashCode),
                createTime.hashCode),
            modifyTime.hashCode),
        realNameVerification.hashCode));
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper('Account')
          ..add('id', id)
          ..add('email', email)
          ..add('name', name)
          ..add('steamId', steamId)
          ..add('avatarUrl', avatarUrl)
          ..add('nickName', nickName)
          ..add('phoneNumber', phoneNumber)
          ..add('steamTradeUrl', steamTradeUrl)
          ..add('steamApiKey', steamApiKey)
          ..add('createTime', createTime)
          ..add('modifyTime', modifyTime)
          ..add('realNameVerification', realNameVerification))
        .toString();
  }
}

class AccountBuilder implements Builder<Account, AccountBuilder> {
  _$Account? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _steamId;
  String? get steamId => _$this._steamId;
  set steamId(String? steamId) => _$this._steamId = steamId;

  String? _avatarUrl;
  String? get avatarUrl => _$this._avatarUrl;
  set avatarUrl(String? avatarUrl) => _$this._avatarUrl = avatarUrl;

  String? _nickName;
  String? get nickName => _$this._nickName;
  set nickName(String? nickName) => _$this._nickName = nickName;

  String? _phoneNumber;
  String? get phoneNumber => _$this._phoneNumber;
  set phoneNumber(String? phoneNumber) => _$this._phoneNumber = phoneNumber;

  String? _steamTradeUrl;
  String? get steamTradeUrl => _$this._steamTradeUrl;
  set steamTradeUrl(String? steamTradeUrl) =>
      _$this._steamTradeUrl = steamTradeUrl;

  String? _steamApiKey;
  String? get steamApiKey => _$this._steamApiKey;
  set steamApiKey(String? steamApiKey) => _$this._steamApiKey = steamApiKey;

  DateTime? _createTime;
  DateTime? get createTime => _$this._createTime;
  set createTime(DateTime? createTime) => _$this._createTime = createTime;

  DateTime? _modifyTime;
  DateTime? get modifyTime => _$this._modifyTime;
  set modifyTime(DateTime? modifyTime) => _$this._modifyTime = modifyTime;

  bool? _realNameVerification;
  bool? get realNameVerification => _$this._realNameVerification;
  set realNameVerification(bool? realNameVerification) =>
      _$this._realNameVerification = realNameVerification;

  AccountBuilder() {
    Account._defaults(this);
  }

  AccountBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _email = $v.email;
      _name = $v.name;
      _steamId = $v.steamId;
      _avatarUrl = $v.avatarUrl;
      _nickName = $v.nickName;
      _phoneNumber = $v.phoneNumber;
      _steamTradeUrl = $v.steamTradeUrl;
      _steamApiKey = $v.steamApiKey;
      _createTime = $v.createTime;
      _modifyTime = $v.modifyTime;
      _realNameVerification = $v.realNameVerification;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Account other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$Account;
  }

  @override
  void update(void Function(AccountBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  _$Account build() {
    final _$result = _$v ??
        new _$Account._(
            id: BuiltValueNullFieldError.checkNotNull(id, 'Account', 'id'),
            email: BuiltValueNullFieldError.checkNotNull(
                email, 'Account', 'email'),
            name: name,
            steamId: steamId,
            avatarUrl: avatarUrl,
            nickName: BuiltValueNullFieldError.checkNotNull(
                nickName, 'Account', 'nickName'),
            phoneNumber: BuiltValueNullFieldError.checkNotNull(
                phoneNumber, 'Account', 'phoneNumber'),
            steamTradeUrl: steamTradeUrl,
            steamApiKey: steamApiKey,
            createTime: BuiltValueNullFieldError.checkNotNull(
                createTime, 'Account', 'createTime'),
            modifyTime: BuiltValueNullFieldError.checkNotNull(
                modifyTime, 'Account', 'modifyTime'),
            realNameVerification: BuiltValueNullFieldError.checkNotNull(
                realNameVerification, 'Account', 'realNameVerification'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: always_put_control_body_on_new_line,always_specify_types,annotate_overrides,avoid_annotating_with_dynamic,avoid_as,avoid_catches_without_on_clauses,avoid_returning_this,deprecated_member_use_from_same_package,lines_longer_than_80_chars,omit_local_variable_types,prefer_expression_function_bodies,sort_constructors_first,test_types_in_equals,unnecessary_const,unnecessary_new
