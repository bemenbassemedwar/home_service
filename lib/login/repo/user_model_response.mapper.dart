// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'user_model_response.dart';

class UserModelResponseMapper extends ClassMapperBase<UserModelResponse> {
  UserModelResponseMapper._();

  static UserModelResponseMapper? _instance;
  static UserModelResponseMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = UserModelResponseMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'UserModelResponse';

  static String? _$token(UserModelResponse v) => v.token;
  static const Field<UserModelResponse, String> _f$token =
      Field('token', _$token, opt: true);
  static String? _$name(UserModelResponse v) => v.name;
  static const Field<UserModelResponse, String> _f$name =
      Field('name', _$name, opt: true);
  static String? _$email(UserModelResponse v) => v.email;
  static const Field<UserModelResponse, String> _f$email =
      Field('email', _$email, opt: true);

  @override
  final MappableFields<UserModelResponse> fields = const {
    #token: _f$token,
    #name: _f$name,
    #email: _f$email,
  };

  static UserModelResponse _instantiate(DecodingData data) {
    return UserModelResponse(
        token: data.dec(_f$token),
        name: data.dec(_f$name),
        email: data.dec(_f$email));
  }

  @override
  final Function instantiate = _instantiate;

  static UserModelResponse fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<UserModelResponse>(map);
  }

  static UserModelResponse fromJson(String json) {
    return ensureInitialized().decodeJson<UserModelResponse>(json);
  }
}

mixin UserModelResponseMappable {
  String toJson() {
    return UserModelResponseMapper.ensureInitialized()
        .encodeJson<UserModelResponse>(this as UserModelResponse);
  }

  Map<String, dynamic> toMap() {
    return UserModelResponseMapper.ensureInitialized()
        .encodeMap<UserModelResponse>(this as UserModelResponse);
  }

  UserModelResponseCopyWith<UserModelResponse, UserModelResponse,
          UserModelResponse>
      get copyWith => _UserModelResponseCopyWithImpl(
          this as UserModelResponse, $identity, $identity);
  @override
  String toString() {
    return UserModelResponseMapper.ensureInitialized()
        .stringifyValue(this as UserModelResponse);
  }

  @override
  bool operator ==(Object other) {
    return UserModelResponseMapper.ensureInitialized()
        .equalsValue(this as UserModelResponse, other);
  }

  @override
  int get hashCode {
    return UserModelResponseMapper.ensureInitialized()
        .hashValue(this as UserModelResponse);
  }
}

extension UserModelResponseValueCopy<$R, $Out>
    on ObjectCopyWith<$R, UserModelResponse, $Out> {
  UserModelResponseCopyWith<$R, UserModelResponse, $Out>
      get $asUserModelResponse =>
          $base.as((v, t, t2) => _UserModelResponseCopyWithImpl(v, t, t2));
}

abstract class UserModelResponseCopyWith<$R, $In extends UserModelResponse,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? token, String? name, String? email});
  UserModelResponseCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _UserModelResponseCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, UserModelResponse, $Out>
    implements UserModelResponseCopyWith<$R, UserModelResponse, $Out> {
  _UserModelResponseCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<UserModelResponse> $mapper =
      UserModelResponseMapper.ensureInitialized();
  @override
  $R call(
          {Object? token = $none,
          Object? name = $none,
          Object? email = $none}) =>
      $apply(FieldCopyWithData({
        if (token != $none) #token: token,
        if (name != $none) #name: name,
        if (email != $none) #email: email
      }));
  @override
  UserModelResponse $make(CopyWithData data) => UserModelResponse(
      token: data.get(#token, or: $value.token),
      name: data.get(#name, or: $value.name),
      email: data.get(#email, or: $value.email));

  @override
  UserModelResponseCopyWith<$R2, UserModelResponse, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _UserModelResponseCopyWithImpl($value, $cast, t);
}
