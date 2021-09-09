//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:app_client/openapi/src/model/account.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'pack_account.g.dart';

/// PackAccount
///
/// Properties:
/// * [code] 
/// * [msg] 
/// * [data] 
abstract class PackAccount implements Built<PackAccount, PackAccountBuilder> {
    @BuiltValueField(wireName: r'code')
    int? get code;

    @BuiltValueField(wireName: r'msg')
    String? get msg;

    @BuiltValueField(wireName: r'data')
    Account? get data;

    PackAccount._();

    @BuiltValueHook(initializeBuilder: true)
    static void _defaults(PackAccountBuilder b) => b;

    factory PackAccount([void updates(PackAccountBuilder b)]) = _$PackAccount;

    @BuiltValueSerializer(custom: true)
    static Serializer<PackAccount> get serializer => _$PackAccountSerializer();
}

class _$PackAccountSerializer implements StructuredSerializer<PackAccount> {
    @override
    final Iterable<Type> types = const [PackAccount, _$PackAccount];

    @override
    final String wireName = r'PackAccount';

    @override
    Iterable<Object?> serialize(Serializers serializers, PackAccount object,
        {FullType specifiedType = FullType.unspecified}) {
        final result = <Object?>[];
        if (object.code != null) {
            result
                ..add(r'code')
                ..add(serializers.serialize(object.code,
                    specifiedType: const FullType(int)));
        }
        if (object.msg != null) {
            result
                ..add(r'msg')
                ..add(serializers.serialize(object.msg,
                    specifiedType: const FullType(String)));
        }
        if (object.data != null) {
            result
                ..add(r'data')
                ..add(serializers.serialize(object.data,
                    specifiedType: const FullType(Account)));
        }
        return result;
    }

    @override
    PackAccount deserialize(Serializers serializers, Iterable<Object?> serialized,
        {FullType specifiedType = FullType.unspecified}) {
        final result = PackAccountBuilder();

        final iterator = serialized.iterator;
        while (iterator.moveNext()) {
            final key = iterator.current as String;
            iterator.moveNext();
            final Object? value = iterator.current;
            switch (key) {
                case r'code':
                    result.code = serializers.deserialize(value,
                        specifiedType: const FullType(int)) as int;
                    break;
                case r'msg':
                    result.msg = serializers.deserialize(value,
                        specifiedType: const FullType(String)) as String;
                    break;
                case r'data':
                    result.data.replace(serializers.deserialize(value,
                        specifiedType: const FullType(Account)) as Account);
                    break;
            }
        }
        return result.build();
    }
}

