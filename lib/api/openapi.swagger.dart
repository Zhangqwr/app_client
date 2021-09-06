import 'package:json_annotation/json_annotation.dart';
import 'package:collection/collection.dart';

import 'package:chopper/chopper.dart';
import 'package:chopper/chopper.dart' as chopper;

part 'openapi.swagger.chopper.dart';
part 'openapi.swagger.g.dart';

// **************************************************************************
// SwaggerChopperGenerator
// **************************************************************************

@ChopperApi()
abstract class Openapi extends ChopperService {
  static Openapi create([ChopperClient? client]) {
    if (client != null) {
      return _$Openapi(client);
    }

    final newClient = ChopperClient(
      services: [_$Openapi()],
      converter: $JsonSerializableConverter(), /*baseUrl: YOUR_BASE_URL*/
    );
    return _$Openapi(newClient);
  }

  ///Auth:Login
  @Post(path: '/api/login/passwd')
  Future<chopper.Response<PackAccount>> apiLoginPasswdPost(
      {@Body() required UserInLogin? body});

  ///Auth:Register
  @Post(path: '/api/login')
  Future<chopper.Response<Account>> apiLoginPost(
      {@Body() required BodyAuthRegisterApiLoginPost? body});

  ///Auth:Debug
  @Get(path: '/api/login/debug')
  Future<chopper.Response<PackAccount>> apiLoginDebugGet();

  ///Users:Get-Current-User
  @Get(path: '/api/user/xx')
  Future<chopper.Response<PackAccount>> apiUserXxGet();

  ///Version
  @Get(path: '/control/version')
  Future<chopper.Response<ControlVersion>> controlVersionGet();

  ///Environment
  @Get(path: '/control/environ')
  Future<chopper.Response<ControlEnviron>> controlEnvironGet();

  ///Heart beat
  @Get(path: '/control/heartbeat')
  Future<chopper.Response<ControlHeartBeat>> controlHeartbeatGet();

  ///Health
  @Get(path: '/control/health')
  Future<chopper.Response<ControlHealth>> controlHealthGet();
}

final Map<Type, Object Function(Map<String, dynamic>)>
    OpenapiJsonDecoderMappings = {
  Account: Account.fromJsonFactory,
  BodyAuthRegisterApiLoginPost: BodyAuthRegisterApiLoginPost.fromJsonFactory,
  ControlEnviron: ControlEnviron.fromJsonFactory,
  ControlHealth: ControlHealth.fromJsonFactory,
  ControlHealthCheck: ControlHealthCheck.fromJsonFactory,
  ControlHealthError: ControlHealthError.fromJsonFactory,
  ControlHeartBeat: ControlHeartBeat.fromJsonFactory,
  ControlVersion: ControlVersion.fromJsonFactory,
  HTTPValidationError: HTTPValidationError.fromJsonFactory,
  PackAccount: PackAccount.fromJsonFactory,
  UserInCreate: UserInCreate.fromJsonFactory,
  UserInLogin: UserInLogin.fromJsonFactory,
  ValidationError: ValidationError.fromJsonFactory,
};

@JsonSerializable(explicitToJson: true)
class Account {
  Account({
    this.id,
    this.email,
    this.name,
    this.steamId,
    this.avatarUrl,
    this.nickName,
    this.phoneNumber,
    this.steamTradeUrl,
    this.steamApiKey,
    this.createTime,
    this.modifyTime,
    this.realNameVerification,
    this.token,
  });

  factory Account.fromJson(Map<String, dynamic> json) =>
      _$AccountFromJson(json);

  @JsonKey(name: 'id', includeIfNull: false)
  final int? id;
  @JsonKey(name: 'email', includeIfNull: false, defaultValue: '')
  final String? email;
  @JsonKey(name: 'name', includeIfNull: false, defaultValue: '')
  final String? name;
  @JsonKey(name: 'steam_id', includeIfNull: false, defaultValue: '')
  final String? steamId;
  @JsonKey(name: 'avatar_url', includeIfNull: false, defaultValue: '')
  final String? avatarUrl;
  @JsonKey(name: 'nick_name', includeIfNull: false, defaultValue: '')
  final String? nickName;
  @JsonKey(name: 'phone_number', includeIfNull: false, defaultValue: '')
  final String? phoneNumber;
  @JsonKey(name: 'steam_trade_url', includeIfNull: false, defaultValue: '')
  final String? steamTradeUrl;
  @JsonKey(name: 'steam_api_key', includeIfNull: false, defaultValue: '')
  final String? steamApiKey;
  @JsonKey(name: 'create_time', includeIfNull: false)
  final DateTime? createTime;
  @JsonKey(name: 'modify_time', includeIfNull: false)
  final DateTime? modifyTime;
  @JsonKey(name: 'real_name_verification', includeIfNull: false)
  final bool? realNameVerification;
  @JsonKey(name: 'token', includeIfNull: false, defaultValue: '')
  final String? token;
  static const fromJsonFactory = _$AccountFromJson;
  static const toJsonFactory = _$AccountToJson;
  Map<String, dynamic> toJson() => _$AccountToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is Account &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.steamId, steamId) ||
                const DeepCollectionEquality()
                    .equals(other.steamId, steamId)) &&
            (identical(other.avatarUrl, avatarUrl) ||
                const DeepCollectionEquality()
                    .equals(other.avatarUrl, avatarUrl)) &&
            (identical(other.nickName, nickName) ||
                const DeepCollectionEquality()
                    .equals(other.nickName, nickName)) &&
            (identical(other.phoneNumber, phoneNumber) ||
                const DeepCollectionEquality()
                    .equals(other.phoneNumber, phoneNumber)) &&
            (identical(other.steamTradeUrl, steamTradeUrl) ||
                const DeepCollectionEquality()
                    .equals(other.steamTradeUrl, steamTradeUrl)) &&
            (identical(other.steamApiKey, steamApiKey) ||
                const DeepCollectionEquality()
                    .equals(other.steamApiKey, steamApiKey)) &&
            (identical(other.createTime, createTime) ||
                const DeepCollectionEquality()
                    .equals(other.createTime, createTime)) &&
            (identical(other.modifyTime, modifyTime) ||
                const DeepCollectionEquality()
                    .equals(other.modifyTime, modifyTime)) &&
            (identical(other.realNameVerification, realNameVerification) ||
                const DeepCollectionEquality().equals(
                    other.realNameVerification, realNameVerification)) &&
            (identical(other.token, token) ||
                const DeepCollectionEquality().equals(other.token, token)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(steamId) ^
      const DeepCollectionEquality().hash(avatarUrl) ^
      const DeepCollectionEquality().hash(nickName) ^
      const DeepCollectionEquality().hash(phoneNumber) ^
      const DeepCollectionEquality().hash(steamTradeUrl) ^
      const DeepCollectionEquality().hash(steamApiKey) ^
      const DeepCollectionEquality().hash(createTime) ^
      const DeepCollectionEquality().hash(modifyTime) ^
      const DeepCollectionEquality().hash(realNameVerification) ^
      const DeepCollectionEquality().hash(token) ^
      runtimeType.hashCode;
}

extension $AccountExtension on Account {
  Account copyWith(
      {int? id,
      String? email,
      String? name,
      String? steamId,
      String? avatarUrl,
      String? nickName,
      String? phoneNumber,
      String? steamTradeUrl,
      String? steamApiKey,
      DateTime? createTime,
      DateTime? modifyTime,
      bool? realNameVerification,
      String? token}) {
    return Account(
        id: id ?? this.id,
        email: email ?? this.email,
        name: name ?? this.name,
        steamId: steamId ?? this.steamId,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        nickName: nickName ?? this.nickName,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        steamTradeUrl: steamTradeUrl ?? this.steamTradeUrl,
        steamApiKey: steamApiKey ?? this.steamApiKey,
        createTime: createTime ?? this.createTime,
        modifyTime: modifyTime ?? this.modifyTime,
        realNameVerification: realNameVerification ?? this.realNameVerification,
        token: token ?? this.token);
  }
}

@JsonSerializable(explicitToJson: true)
class BodyAuthRegisterApiLoginPost {
  BodyAuthRegisterApiLoginPost({
    this.user,
  });

  factory BodyAuthRegisterApiLoginPost.fromJson(Map<String, dynamic> json) =>
      _$BodyAuthRegisterApiLoginPostFromJson(json);

  @JsonKey(name: 'user', includeIfNull: false)
  final UserInCreate? user;
  static const fromJsonFactory = _$BodyAuthRegisterApiLoginPostFromJson;
  static const toJsonFactory = _$BodyAuthRegisterApiLoginPostToJson;
  Map<String, dynamic> toJson() => _$BodyAuthRegisterApiLoginPostToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is BodyAuthRegisterApiLoginPost &&
            (identical(other.user, user) ||
                const DeepCollectionEquality().equals(other.user, user)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(user) ^ runtimeType.hashCode;
}

extension $BodyAuthRegisterApiLoginPostExtension
    on BodyAuthRegisterApiLoginPost {
  BodyAuthRegisterApiLoginPost copyWith({UserInCreate? user}) {
    return BodyAuthRegisterApiLoginPost(user: user ?? this.user);
  }
}

@JsonSerializable(explicitToJson: true)
class ControlEnviron {
  ControlEnviron({
    this.environ,
  });

  factory ControlEnviron.fromJson(Map<String, dynamic> json) =>
      _$ControlEnvironFromJson(json);

  @JsonKey(name: 'environ', includeIfNull: false)
  final Object? environ;
  static const fromJsonFactory = _$ControlEnvironFromJson;
  static const toJsonFactory = _$ControlEnvironToJson;
  Map<String, dynamic> toJson() => _$ControlEnvironToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is ControlEnviron &&
            (identical(other.environ, environ) ||
                const DeepCollectionEquality().equals(other.environ, environ)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(environ) ^ runtimeType.hashCode;
}

extension $ControlEnvironExtension on ControlEnviron {
  ControlEnviron copyWith({Object? environ}) {
    return ControlEnviron(environ: environ ?? this.environ);
  }
}

@JsonSerializable(explicitToJson: true)
class ControlHealth {
  ControlHealth({
    this.status,
    this.checks,
  });

  factory ControlHealth.fromJson(Map<String, dynamic> json) =>
      _$ControlHealthFromJson(json);

  @JsonKey(name: 'status', includeIfNull: false)
  final bool? status;
  @JsonKey(
      name: 'checks',
      includeIfNull: false,
      defaultValue: <ControlHealthCheck>[])
  final List<ControlHealthCheck>? checks;
  static const fromJsonFactory = _$ControlHealthFromJson;
  static const toJsonFactory = _$ControlHealthToJson;
  Map<String, dynamic> toJson() => _$ControlHealthToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is ControlHealth &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.checks, checks) ||
                const DeepCollectionEquality().equals(other.checks, checks)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(checks) ^
      runtimeType.hashCode;
}

extension $ControlHealthExtension on ControlHealth {
  ControlHealth copyWith({bool? status, List<ControlHealthCheck>? checks}) {
    return ControlHealth(
        status: status ?? this.status, checks: checks ?? this.checks);
  }
}

@JsonSerializable(explicitToJson: true)
class ControlHealthCheck {
  ControlHealthCheck({
    this.status,
    this.name,
    this.details,
  });

  factory ControlHealthCheck.fromJson(Map<String, dynamic> json) =>
      _$ControlHealthCheckFromJson(json);

  @JsonKey(name: 'status', includeIfNull: false)
  final bool? status;
  @JsonKey(name: 'name', includeIfNull: false, defaultValue: '')
  final String? name;
  @JsonKey(name: 'details', includeIfNull: false)
  final Object? details;
  static const fromJsonFactory = _$ControlHealthCheckFromJson;
  static const toJsonFactory = _$ControlHealthCheckToJson;
  Map<String, dynamic> toJson() => _$ControlHealthCheckToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is ControlHealthCheck &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.details, details) ||
                const DeepCollectionEquality().equals(other.details, details)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(details) ^
      runtimeType.hashCode;
}

extension $ControlHealthCheckExtension on ControlHealthCheck {
  ControlHealthCheck copyWith({bool? status, String? name, Object? details}) {
    return ControlHealthCheck(
        status: status ?? this.status,
        name: name ?? this.name,
        details: details ?? this.details);
  }
}

@JsonSerializable(explicitToJson: true)
class ControlHealthError {
  ControlHealthError({
    this.detail,
  });

  factory ControlHealthError.fromJson(Map<String, dynamic> json) =>
      _$ControlHealthErrorFromJson(json);

  @JsonKey(name: 'detail', includeIfNull: false)
  final dynamic detail;
  static const fromJsonFactory = _$ControlHealthErrorFromJson;
  static const toJsonFactory = _$ControlHealthErrorToJson;
  Map<String, dynamic> toJson() => _$ControlHealthErrorToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is ControlHealthError &&
            (identical(other.detail, detail) ||
                const DeepCollectionEquality().equals(other.detail, detail)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(detail) ^ runtimeType.hashCode;
}

extension $ControlHealthErrorExtension on ControlHealthError {
  ControlHealthError copyWith({dynamic? detail}) {
    return ControlHealthError(detail: detail ?? this.detail);
  }
}

@JsonSerializable(explicitToJson: true)
class ControlHeartBeat {
  ControlHeartBeat({
    this.isAlive,
  });

  factory ControlHeartBeat.fromJson(Map<String, dynamic> json) =>
      _$ControlHeartBeatFromJson(json);

  @JsonKey(name: 'is_alive', includeIfNull: false)
  final bool? isAlive;
  static const fromJsonFactory = _$ControlHeartBeatFromJson;
  static const toJsonFactory = _$ControlHeartBeatToJson;
  Map<String, dynamic> toJson() => _$ControlHeartBeatToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is ControlHeartBeat &&
            (identical(other.isAlive, isAlive) ||
                const DeepCollectionEquality().equals(other.isAlive, isAlive)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(isAlive) ^ runtimeType.hashCode;
}

extension $ControlHeartBeatExtension on ControlHeartBeat {
  ControlHeartBeat copyWith({bool? isAlive}) {
    return ControlHeartBeat(isAlive: isAlive ?? this.isAlive);
  }
}

@JsonSerializable(explicitToJson: true)
class ControlVersion {
  ControlVersion({
    this.version,
  });

  factory ControlVersion.fromJson(Map<String, dynamic> json) =>
      _$ControlVersionFromJson(json);

  @JsonKey(name: 'version', includeIfNull: false, defaultValue: '')
  final String? version;
  static const fromJsonFactory = _$ControlVersionFromJson;
  static const toJsonFactory = _$ControlVersionToJson;
  Map<String, dynamic> toJson() => _$ControlVersionToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is ControlVersion &&
            (identical(other.version, version) ||
                const DeepCollectionEquality().equals(other.version, version)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(version) ^ runtimeType.hashCode;
}

extension $ControlVersionExtension on ControlVersion {
  ControlVersion copyWith({String? version}) {
    return ControlVersion(version: version ?? this.version);
  }
}

@JsonSerializable(explicitToJson: true)
class HTTPValidationError {
  HTTPValidationError({
    this.errors,
  });

  factory HTTPValidationError.fromJson(Map<String, dynamic> json) =>
      _$HTTPValidationErrorFromJson(json);

  @JsonKey(
      name: 'errors', includeIfNull: false, defaultValue: <ValidationError>[])
  final List<ValidationError>? errors;
  static const fromJsonFactory = _$HTTPValidationErrorFromJson;
  static const toJsonFactory = _$HTTPValidationErrorToJson;
  Map<String, dynamic> toJson() => _$HTTPValidationErrorToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is HTTPValidationError &&
            (identical(other.errors, errors) ||
                const DeepCollectionEquality().equals(other.errors, errors)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(errors) ^ runtimeType.hashCode;
}

extension $HTTPValidationErrorExtension on HTTPValidationError {
  HTTPValidationError copyWith({List<ValidationError>? errors}) {
    return HTTPValidationError(errors: errors ?? this.errors);
  }
}

@JsonSerializable(explicitToJson: true)
class PackAccount {
  PackAccount({
    this.code,
    this.msg,
    this.data,
  });

  factory PackAccount.fromJson(Map<String, dynamic> json) =>
      _$PackAccountFromJson(json);

  @JsonKey(name: 'code', includeIfNull: false)
  final int? code;
  @JsonKey(name: 'msg', includeIfNull: false, defaultValue: '')
  final String? msg;
  @JsonKey(name: 'data', includeIfNull: false)
  final Account? data;
  static const fromJsonFactory = _$PackAccountFromJson;
  static const toJsonFactory = _$PackAccountToJson;
  Map<String, dynamic> toJson() => _$PackAccountToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is PackAccount &&
            (identical(other.code, code) ||
                const DeepCollectionEquality().equals(other.code, code)) &&
            (identical(other.msg, msg) ||
                const DeepCollectionEquality().equals(other.msg, msg)) &&
            (identical(other.data, data) ||
                const DeepCollectionEquality().equals(other.data, data)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^
      const DeepCollectionEquality().hash(msg) ^
      const DeepCollectionEquality().hash(data) ^
      runtimeType.hashCode;
}

extension $PackAccountExtension on PackAccount {
  PackAccount copyWith({int? code, String? msg, Account? data}) {
    return PackAccount(
        code: code ?? this.code, msg: msg ?? this.msg, data: data ?? this.data);
  }
}

@JsonSerializable(explicitToJson: true)
class UserInCreate {
  UserInCreate({
    this.phone,
    this.verify,
  });

  factory UserInCreate.fromJson(Map<String, dynamic> json) =>
      _$UserInCreateFromJson(json);

  @JsonKey(name: 'phone', includeIfNull: false, defaultValue: '')
  final String? phone;
  @JsonKey(name: 'verify', includeIfNull: false, defaultValue: '')
  final String? verify;
  static const fromJsonFactory = _$UserInCreateFromJson;
  static const toJsonFactory = _$UserInCreateToJson;
  Map<String, dynamic> toJson() => _$UserInCreateToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is UserInCreate &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.verify, verify) ||
                const DeepCollectionEquality().equals(other.verify, verify)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(verify) ^
      runtimeType.hashCode;
}

extension $UserInCreateExtension on UserInCreate {
  UserInCreate copyWith({String? phone, String? verify}) {
    return UserInCreate(
        phone: phone ?? this.phone, verify: verify ?? this.verify);
  }
}

@JsonSerializable(explicitToJson: true)
class UserInLogin {
  UserInLogin({
    this.userName,
    this.password,
  });

  factory UserInLogin.fromJson(Map<String, dynamic> json) =>
      _$UserInLoginFromJson(json);

  @JsonKey(name: 'userName', includeIfNull: false, defaultValue: '')
  final String? userName;
  @JsonKey(name: 'password', includeIfNull: false, defaultValue: '')
  final String? password;
  static const fromJsonFactory = _$UserInLoginFromJson;
  static const toJsonFactory = _$UserInLoginToJson;
  Map<String, dynamic> toJson() => _$UserInLoginToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is UserInLogin &&
            (identical(other.userName, userName) ||
                const DeepCollectionEquality()
                    .equals(other.userName, userName)) &&
            (identical(other.password, password) ||
                const DeepCollectionEquality()
                    .equals(other.password, password)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(userName) ^
      const DeepCollectionEquality().hash(password) ^
      runtimeType.hashCode;
}

extension $UserInLoginExtension on UserInLogin {
  UserInLogin copyWith({String? userName, String? password}) {
    return UserInLogin(
        userName: userName ?? this.userName,
        password: password ?? this.password);
  }
}

@JsonSerializable(explicitToJson: true)
class ValidationError {
  ValidationError({
    this.loc,
    this.msg,
    this.type,
  });

  factory ValidationError.fromJson(Map<String, dynamic> json) =>
      _$ValidationErrorFromJson(json);

  @JsonKey(name: 'loc', includeIfNull: false, defaultValue: <String>[])
  final List<String>? loc;
  @JsonKey(name: 'msg', includeIfNull: false, defaultValue: '')
  final String? msg;
  @JsonKey(name: 'type', includeIfNull: false, defaultValue: '')
  final String? type;
  static const fromJsonFactory = _$ValidationErrorFromJson;
  static const toJsonFactory = _$ValidationErrorToJson;
  Map<String, dynamic> toJson() => _$ValidationErrorToJson(this);

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other is ValidationError &&
            (identical(other.loc, loc) ||
                const DeepCollectionEquality().equals(other.loc, loc)) &&
            (identical(other.msg, msg) ||
                const DeepCollectionEquality().equals(other.msg, msg)) &&
            (identical(other.type, type) ||
                const DeepCollectionEquality().equals(other.type, type)));
  }

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(loc) ^
      const DeepCollectionEquality().hash(msg) ^
      const DeepCollectionEquality().hash(type) ^
      runtimeType.hashCode;
}

extension $ValidationErrorExtension on ValidationError {
  ValidationError copyWith({List<String>? loc, String? msg, String? type}) {
    return ValidationError(
        loc: loc ?? this.loc, msg: msg ?? this.msg, type: type ?? this.type);
  }
}

typedef $JsonFactory<T> = T Function(Map<String, dynamic> json);

class $CustomJsonDecoder {
  $CustomJsonDecoder(this.factories);

  final Map<Type, $JsonFactory> factories;

  dynamic decode<T>(dynamic entity) {
    if (entity is Iterable) {
      return _decodeList<T>(entity);
    }

    if (entity is T) {
      return entity;
    }

    if (entity is Map<String, dynamic>) {
      return _decodeMap<T>(entity);
    }

    return entity;
  }

  T _decodeMap<T>(Map<String, dynamic> values) {
    final jsonFactory = factories[T];
    if (jsonFactory == null || jsonFactory is! $JsonFactory<T>) {
      return throw "Could not find factory for type $T. Is '$T: $T.fromJsonFactory' included in the CustomJsonDecoder instance creation in bootstrapper.dart?";
    }

    return jsonFactory(values);
  }

  List<T> _decodeList<T>(Iterable values) =>
      values.where((v) => v != null).map<T>((v) => decode<T>(v) as T).toList();
}

class $JsonSerializableConverter extends chopper.JsonConverter {
  @override
  chopper.Response<ResultType> convertResponse<ResultType, Item>(
      chopper.Response response) {
    if (response.bodyString.isEmpty) {
      // In rare cases, when let's say 204 (no content) is returned -
      // we cannot decode the missing json with the result type specified
      return chopper.Response(response.base, null, error: response.error);
    }

    final jsonRes = super.convertResponse(response);
    return jsonRes.copyWith<ResultType>(
        body: $jsonDecoder.decode<Item>(jsonRes.body) as ResultType);
  }
}

final $jsonDecoder = $CustomJsonDecoder(OpenapiJsonDecoderMappings);

// ignore: unused_element
String? _dateToJson(DateTime? date) {
  if (date == null) {
    return null;
  }

  final year = date.year.toString();
  final month = date.month < 10 ? '0${date.month}' : date.month.toString();
  final day = date.day < 10 ? '0${date.day}' : date.day.toString();

  return '$year-$month-$day';
}
