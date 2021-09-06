// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'openapi.swagger.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Account _$AccountFromJson(Map<String, dynamic> json) {
  return Account(
    id: json['id'] as int?,
    email: json['email'] as String? ?? '',
    name: json['name'] as String? ?? '',
    steamId: json['steam_id'] as String? ?? '',
    avatarUrl: json['avatar_url'] as String? ?? '',
    nickName: json['nick_name'] as String? ?? '',
    phoneNumber: json['phone_number'] as String? ?? '',
    steamTradeUrl: json['steam_trade_url'] as String? ?? '',
    steamApiKey: json['steam_api_key'] as String? ?? '',
    createTime: json['create_time'] == null
        ? null
        : DateTime.parse(json['create_time'] as String),
    modifyTime: json['modify_time'] == null
        ? null
        : DateTime.parse(json['modify_time'] as String),
    realNameVerification: json['real_name_verification'] as bool?,
    token: json['token'] as String? ?? '',
  );
}

Map<String, dynamic> _$AccountToJson(Account instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);
  writeNotNull('email', instance.email);
  writeNotNull('name', instance.name);
  writeNotNull('steam_id', instance.steamId);
  writeNotNull('avatar_url', instance.avatarUrl);
  writeNotNull('nick_name', instance.nickName);
  writeNotNull('phone_number', instance.phoneNumber);
  writeNotNull('steam_trade_url', instance.steamTradeUrl);
  writeNotNull('steam_api_key', instance.steamApiKey);
  writeNotNull('create_time', instance.createTime?.toIso8601String());
  writeNotNull('modify_time', instance.modifyTime?.toIso8601String());
  writeNotNull('real_name_verification', instance.realNameVerification);
  writeNotNull('token', instance.token);
  return val;
}

BodyAuthRegisterApiLoginPost _$BodyAuthRegisterApiLoginPostFromJson(
    Map<String, dynamic> json) {
  return BodyAuthRegisterApiLoginPost(
    user: json['user'] == null
        ? null
        : UserInCreate.fromJson(json['user'] as Map<String, dynamic>),
  );
}

Map<String, dynamic> _$BodyAuthRegisterApiLoginPostToJson(
    BodyAuthRegisterApiLoginPost instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('user', instance.user?.toJson());
  return val;
}

ControlEnviron _$ControlEnvironFromJson(Map<String, dynamic> json) {
  return ControlEnviron(
    environ: json['environ'],
  );
}

Map<String, dynamic> _$ControlEnvironToJson(ControlEnviron instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('environ', instance.environ);
  return val;
}

ControlHealth _$ControlHealthFromJson(Map<String, dynamic> json) {
  return ControlHealth(
    status: json['status'] as bool?,
    checks: (json['checks'] as List<dynamic>?)
            ?.map((e) => ControlHealthCheck.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [],
  );
}

Map<String, dynamic> _$ControlHealthToJson(ControlHealth instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('status', instance.status);
  writeNotNull('checks', instance.checks?.map((e) => e.toJson()).toList());
  return val;
}

ControlHealthCheck _$ControlHealthCheckFromJson(Map<String, dynamic> json) {
  return ControlHealthCheck(
    status: json['status'] as bool?,
    name: json['name'] as String? ?? '',
    details: json['details'],
  );
}

Map<String, dynamic> _$ControlHealthCheckToJson(ControlHealthCheck instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('status', instance.status);
  writeNotNull('name', instance.name);
  writeNotNull('details', instance.details);
  return val;
}

ControlHealthError _$ControlHealthErrorFromJson(Map<String, dynamic> json) {
  return ControlHealthError(
    detail: json['detail'],
  );
}

Map<String, dynamic> _$ControlHealthErrorToJson(ControlHealthError instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('detail', instance.detail);
  return val;
}

ControlHeartBeat _$ControlHeartBeatFromJson(Map<String, dynamic> json) {
  return ControlHeartBeat(
    isAlive: json['is_alive'] as bool?,
  );
}

Map<String, dynamic> _$ControlHeartBeatToJson(ControlHeartBeat instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('is_alive', instance.isAlive);
  return val;
}

ControlVersion _$ControlVersionFromJson(Map<String, dynamic> json) {
  return ControlVersion(
    version: json['version'] as String? ?? '',
  );
}

Map<String, dynamic> _$ControlVersionToJson(ControlVersion instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('version', instance.version);
  return val;
}

HTTPValidationError _$HTTPValidationErrorFromJson(Map<String, dynamic> json) {
  return HTTPValidationError(
    errors: (json['errors'] as List<dynamic>?)
            ?.map((e) => ValidationError.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [],
  );
}

Map<String, dynamic> _$HTTPValidationErrorToJson(HTTPValidationError instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('errors', instance.errors?.map((e) => e.toJson()).toList());
  return val;
}

PackAccount _$PackAccountFromJson(Map<String, dynamic> json) {
  return PackAccount(
    code: json['code'] as int?,
    msg: json['msg'] as String? ?? '',
    data: json['data'] == null
        ? null
        : Account.fromJson(json['data'] as Map<String, dynamic>),
  );
}

Map<String, dynamic> _$PackAccountToJson(PackAccount instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('code', instance.code);
  writeNotNull('msg', instance.msg);
  writeNotNull('data', instance.data?.toJson());
  return val;
}

UserInCreate _$UserInCreateFromJson(Map<String, dynamic> json) {
  return UserInCreate(
    phone: json['phone'] as String? ?? '',
    verify: json['verify'] as String? ?? '',
  );
}

Map<String, dynamic> _$UserInCreateToJson(UserInCreate instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('phone', instance.phone);
  writeNotNull('verify', instance.verify);
  return val;
}

UserInLogin _$UserInLoginFromJson(Map<String, dynamic> json) {
  return UserInLogin(
    userName: json['userName'] as String? ?? '',
    password: json['password'] as String? ?? '',
  );
}

Map<String, dynamic> _$UserInLoginToJson(UserInLogin instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('userName', instance.userName);
  writeNotNull('password', instance.password);
  return val;
}

ValidationError _$ValidationErrorFromJson(Map<String, dynamic> json) {
  return ValidationError(
    loc:
        (json['loc'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
    msg: json['msg'] as String? ?? '',
    type: json['type'] as String? ?? '',
  );
}

Map<String, dynamic> _$ValidationErrorToJson(ValidationError instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('loc', instance.loc);
  writeNotNull('msg', instance.msg);
  writeNotNull('type', instance.type);
  return val;
}
