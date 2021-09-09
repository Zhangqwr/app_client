//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_in_login.g.dart';

/// UserInLogin
///
/// Properties:
/// * [userName] 
/// * [password] 
abstract class UserInLogin implements Built<UserInLogin, UserInLoginBuilder> {
    @BuiltValueField(wireName: r'userName')
    String get userName;

    @BuiltValueField(wireName: r'password')
    String get password;

    UserInLogin._();

    @BuiltValueHook(initializeBuilder: true)
    static void _defaults(UserInLoginBuilder b) => b;

    factory UserInLogin([void updates(UserInLoginBuilder b)]) = _$UserInLogin;

    @BuiltValueSerializer(custom: true)
    static Serializer<UserInLogin> get serializer => _$UserInLoginSerializer();
}

class _$UserInLoginSerializer implements StructuredSerializer<UserInLogin> {
    @override
    final Iterable<Type> types = const [UserInLogin, _$UserInLogin];

    @override
    final String wireName = r'UserInLogin';

    @override
    Iterable<Object?> serialize(Serializers serializers, UserInLogin object,
        {FullType specifiedType = FullType.unspecified}) {
        final result = <Object?>[];
        result
            ..add(r'userName')
            ..add(serializers.serialize(object.userName,
                specifiedType: const FullType(String)));
        result
            ..add(r'password')
            ..add(serializers.serialize(object.password,
                specifiedType: const FullType(String)));
        return result;
    }

    @override
    UserInLogin deserialize(Serializers serializers, Iterable<Object?> serialized,
        {FullType specifiedType = FullType.unspecified}) {
        final result = UserInLoginBuilder();

        final iterator = serialized.iterator;
        while (iterator.moveNext()) {
            final key = iterator.current as String;
            iterator.moveNext();
            final Object? value = iterator.current;
            switch (key) {
                case r'userName':
                    result.userName = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
                case r'password':
                    result.password = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
            }
        }
        return result.build();
    }
}

