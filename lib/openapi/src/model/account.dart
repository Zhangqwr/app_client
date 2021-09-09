//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account.g.dart';

/// Account
///
/// Properties:
/// * [id] 
/// * [email] 
/// * [name] 
/// * [steamId] 
/// * [avatarUrl] 
/// * [nickName] 
/// * [phoneNumber] 
/// * [steamTradeUrl] 
/// * [steamApiKey] 
/// * [createTime] 
/// * [modifyTime] 
/// * [realNameVerification] 
abstract class Account implements Built<Account, AccountBuilder> {
    @BuiltValueField(wireName: r'id')
    int get id;

    @BuiltValueField(wireName: r'email')
    String get email;

    @BuiltValueField(wireName: r'name')
    String? get name;

    @BuiltValueField(wireName: r'steam_id')
    String? get steamId;

    @BuiltValueField(wireName: r'avatar_url')
    String? get avatarUrl;

    @BuiltValueField(wireName: r'nick_name')
    String get nickName;

    @BuiltValueField(wireName: r'phone_number')
    String get phoneNumber;

    @BuiltValueField(wireName: r'steam_trade_url')
    String? get steamTradeUrl;

    @BuiltValueField(wireName: r'steam_api_key')
    String? get steamApiKey;

    @BuiltValueField(wireName: r'create_time')
    DateTime get createTime;

    @BuiltValueField(wireName: r'modify_time')
    DateTime get modifyTime;

    @BuiltValueField(wireName: r'real_name_verification')
    bool get realNameVerification;

    Account._();

    @BuiltValueHook(initializeBuilder: true)
    static void _defaults(AccountBuilder b) => b;

    factory Account([void updates(AccountBuilder b)]) = _$Account;

    @BuiltValueSerializer(custom: true)
    static Serializer<Account> get serializer => _$AccountSerializer();
}

class _$AccountSerializer implements StructuredSerializer<Account> {
    @override
    final Iterable<Type> types = const [Account, _$Account];

    @override
    final String wireName = r'Account';

    @override
    Iterable<Object?> serialize(Serializers serializers, Account object,
        {FullType specifiedType = FullType.unspecified}) {
        final result = <Object?>[];
        result
            ..add(r'id')
            ..add(serializers.serialize(object.id,
                specifiedType: const FullType(int)));
        result
            ..add(r'email')
            ..add(serializers.serialize(object.email,
                specifiedType: const FullType(String)));
        if (object.name != null) {
            result
                ..add(r'name')
                ..add(serializers.serialize(object.name,
                    specifiedType: const FullType(String)));
        }
        if (object.steamId != null) {
            result
                ..add(r'steam_id')
                ..add(serializers.serialize(object.steamId,
                    specifiedType: const FullType(String)));
        }
        if (object.avatarUrl != null) {
            result
                ..add(r'avatar_url')
                ..add(serializers.serialize(object.avatarUrl,
                    specifiedType: const FullType(String)));
        }
        result
            ..add(r'nick_name')
            ..add(serializers.serialize(object.nickName,
                specifiedType: const FullType(String)));
        result
            ..add(r'phone_number')
            ..add(serializers.serialize(object.phoneNumber,
                specifiedType: const FullType(String)));
        if (object.steamTradeUrl != null) {
            result
                ..add(r'steam_trade_url')
                ..add(serializers.serialize(object.steamTradeUrl,
                    specifiedType: const FullType(String)));
        }
        if (object.steamApiKey != null) {
            result
                ..add(r'steam_api_key')
                ..add(serializers.serialize(object.steamApiKey,
                    specifiedType: const FullType(String)));
        }
        result
            ..add(r'create_time')
            ..add(serializers.serialize(object.createTime,
                specifiedType: const FullType(DateTime)));
        result
            ..add(r'modify_time')
            ..add(serializers.serialize(object.modifyTime,
                specifiedType: const FullType(DateTime)));
        result
            ..add(r'real_name_verification')
            ..add(serializers.serialize(object.realNameVerification,
                specifiedType: const FullType(bool)));
        return result;
    }

    @override
    Account deserialize(Serializers serializers, Iterable<Object?> serialized,
        {FullType specifiedType = FullType.unspecified}) {
        final result = AccountBuilder();

        final iterator = serialized.iterator;
        while (iterator.moveNext()) {
            final key = iterator.current as String;
            iterator.moveNext();
            final Object? value = iterator.current;
            switch (key) {
                case r'id':
                    result.id = serializers.deserialize(value,
                        specifiedType: const FullType(int)) as int;
                    break;
                case r'email':
                    result.email = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
                case r'name':
                    result.name = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
                case r'steam_id':
                    result.steamId = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
                case r'avatar_url':
                    result.avatarUrl = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
                case r'nick_name':
                    result.nickName = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
                case r'phone_number':
                    result.phoneNumber = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
                case r'steam_trade_url':
                    result.steamTradeUrl = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
                case r'steam_api_key':
                    result.steamApiKey = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
                case r'create_time':
                    result.createTime = serializers.deserialize(value,
                        specifiedType: const FullType(DateTime)) as DateTime;
                    break;
                case r'modify_time':
                    result.modifyTime = serializers.deserialize(value,
                        specifiedType: const FullType(DateTime)) as DateTime;
                    break;
                case r'real_name_verification':
                    result.realNameVerification = serializers.deserialize(value,
                        specifiedType: const FullType(bool)) as bool;
                    break;
            }
        }
        return result.build();
    }
}

