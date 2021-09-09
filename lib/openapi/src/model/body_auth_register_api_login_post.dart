//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:app_client/openapi/src/model/user_in_create.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_auth_register_api_login_post.g.dart';

/// BodyAuthRegisterApiLoginPost
///
/// Properties:
/// * [user] 
abstract class BodyAuthRegisterApiLoginPost implements Built<BodyAuthRegisterApiLoginPost, BodyAuthRegisterApiLoginPostBuilder> {
    @BuiltValueField(wireName: r'user')
    UserInCreate get user;

    BodyAuthRegisterApiLoginPost._();

    @BuiltValueHook(initializeBuilder: true)
    static void _defaults(BodyAuthRegisterApiLoginPostBuilder b) => b;

    factory BodyAuthRegisterApiLoginPost([void updates(BodyAuthRegisterApiLoginPostBuilder b)]) = _$BodyAuthRegisterApiLoginPost;

    @BuiltValueSerializer(custom: true)
    static Serializer<BodyAuthRegisterApiLoginPost> get serializer => _$BodyAuthRegisterApiLoginPostSerializer();
}

class _$BodyAuthRegisterApiLoginPostSerializer implements StructuredSerializer<BodyAuthRegisterApiLoginPost> {
    @override
    final Iterable<Type> types = const [BodyAuthRegisterApiLoginPost, _$BodyAuthRegisterApiLoginPost];

    @override
    final String wireName = r'BodyAuthRegisterApiLoginPost';

    @override
    Iterable<Object?> serialize(Serializers serializers, BodyAuthRegisterApiLoginPost object,
        {FullType specifiedType = FullType.unspecified}) {
        final result = <Object?>[];
        result
            ..add(r'user')
            ..add(serializers.serialize(object.user,
                specifiedType: const FullType(UserInCreate)));
        return result;
    }

    @override
    BodyAuthRegisterApiLoginPost deserialize(Serializers serializers, Iterable<Object?> serialized,
        {FullType specifiedType = FullType.unspecified}) {
        final result = BodyAuthRegisterApiLoginPostBuilder();

        final iterator = serialized.iterator;
        while (iterator.moveNext()) {
            final key = iterator.current as String;
            iterator.moveNext();
            final Object? value = iterator.current;
            switch (key) {
                case r'user':
                    result.user.replace(serializers.deserialize(value,
                        specifiedType: const FullType(UserInCreate)) as UserInCreate);
                    break;
            }
        }
        return result.build();
    }
}

