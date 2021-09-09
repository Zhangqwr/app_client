//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:app_client/openapi/src/date_serializer.dart';
import 'package:app_client/openapi/src/model/date.dart';

import 'package:app_client/openapi/src/model/account.dart';
import 'package:app_client/openapi/src/model/body_auth_register_api_login_post.dart';
import 'package:app_client/openapi/src/model/http_validation_error.dart';
import 'package:app_client/openapi/src/model/pack_account.dart';
import 'package:app_client/openapi/src/model/user_in_create.dart';
import 'package:app_client/openapi/src/model/user_in_login.dart';
import 'package:app_client/openapi/src/model/validation_error.dart';

part 'serializers.g.dart';

@SerializersFor([
  Account,
  BodyAuthRegisterApiLoginPost,
  HTTPValidationError,
  PackAccount,
  UserInCreate,
  UserInLogin,
  ValidationError,
])
Serializers serializers = (_$serializers.toBuilder()
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer()))
    .build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
