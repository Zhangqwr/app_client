//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_in_create.g.dart';

/// UserInCreate
///
/// Properties:
/// * [phone] 
/// * [verify] 
abstract class UserInCreate implements Built<UserInCreate, UserInCreateBuilder> {
    @BuiltValueField(wireName: r'phone')
    String get phone;

    @BuiltValueField(wireName: r'verify')
    String get verify;

    UserInCreate._();

    @BuiltValueHook(initializeBuilder: true)
    static void _defaults(UserInCreateBuilder b) => b;

    factory UserInCreate([void updates(UserInCreateBuilder b)]) = _$UserInCreate;

    @BuiltValueSerializer(custom: true)
    static Serializer<UserInCreate> get serializer => _$UserInCreateSerializer();
}

class _$UserInCreateSerializer implements StructuredSerializer<UserInCreate> {
    @override
    final Iterable<Type> types = const [UserInCreate, _$UserInCreate];

    @override
    final String wireName = r'UserInCreate';

    @override
    Iterable<Object?> serialize(Serializers serializers, UserInCreate object,
        {FullType specifiedType = FullType.unspecified}) {
        final result = <Object?>[];
        result
            ..add(r'phone')
            ..add(serializers.serialize(object.phone,
                specifiedType: const FullType(String)));
        result
            ..add(r'verify')
            ..add(serializers.serialize(object.verify,
                specifiedType: const FullType(String)));
        return result;
    }

    @override
    UserInCreate deserialize(Serializers serializers, Iterable<Object?> serialized,
        {FullType specifiedType = FullType.unspecified}) {
        final result = UserInCreateBuilder();

        final iterator = serialized.iterator;
        while (iterator.moveNext()) {
            final key = iterator.current as String;
            iterator.moveNext();
            final Object? value = iterator.current;
            switch (key) {
                case r'phone':
                    result.phone = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
                case r'verify':
                    result.verify = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
            }
        }
        return result.build();
    }
}

