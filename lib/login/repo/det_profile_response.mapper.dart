// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'det_profile_response.dart';

class GetProfileResponseMapper extends ClassMapperBase<GetProfileResponse> {
  GetProfileResponseMapper._();

  static GetProfileResponseMapper? _instance;
  static GetProfileResponseMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = GetProfileResponseMapper._());
      DataMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'GetProfileResponse';

  static Data? _$data(GetProfileResponse v) => v.data;
  static const Field<GetProfileResponse, Data> _f$data =
      Field('data', _$data, opt: true);
  static String? _$message(GetProfileResponse v) => v.message;
  static const Field<GetProfileResponse, String> _f$message =
      Field('message', _$message, opt: true);
  static List<dynamic>? _$error(GetProfileResponse v) => v.error;
  static const Field<GetProfileResponse, List<dynamic>> _f$error =
      Field('error', _$error, opt: true);
  static int? _$status(GetProfileResponse v) => v.status;
  static const Field<GetProfileResponse, int> _f$status =
      Field('status', _$status, opt: true);

  @override
  final MappableFields<GetProfileResponse> fields = const {
    #data: _f$data,
    #message: _f$message,
    #error: _f$error,
    #status: _f$status,
  };

  static GetProfileResponse _instantiate(DecodingData data) {
    return GetProfileResponse(
        data: data.dec(_f$data),
        message: data.dec(_f$message),
        error: data.dec(_f$error),
        status: data.dec(_f$status));
  }

  @override
  final Function instantiate = _instantiate;

  static GetProfileResponse fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<GetProfileResponse>(map);
  }

  static GetProfileResponse fromJson(String json) {
    return ensureInitialized().decodeJson<GetProfileResponse>(json);
  }
}

mixin GetProfileResponseMappable {
  String toJson() {
    return GetProfileResponseMapper.ensureInitialized()
        .encodeJson<GetProfileResponse>(this as GetProfileResponse);
  }

  Map<String, dynamic> toMap() {
    return GetProfileResponseMapper.ensureInitialized()
        .encodeMap<GetProfileResponse>(this as GetProfileResponse);
  }

  GetProfileResponseCopyWith<GetProfileResponse, GetProfileResponse,
          GetProfileResponse>
      get copyWith => _GetProfileResponseCopyWithImpl(
          this as GetProfileResponse, $identity, $identity);
  @override
  String toString() {
    return GetProfileResponseMapper.ensureInitialized()
        .stringifyValue(this as GetProfileResponse);
  }

  @override
  bool operator ==(Object other) {
    return GetProfileResponseMapper.ensureInitialized()
        .equalsValue(this as GetProfileResponse, other);
  }

  @override
  int get hashCode {
    return GetProfileResponseMapper.ensureInitialized()
        .hashValue(this as GetProfileResponse);
  }
}

extension GetProfileResponseValueCopy<$R, $Out>
    on ObjectCopyWith<$R, GetProfileResponse, $Out> {
  GetProfileResponseCopyWith<$R, GetProfileResponse, $Out>
      get $asGetProfileResponse =>
          $base.as((v, t, t2) => _GetProfileResponseCopyWithImpl(v, t, t2));
}

abstract class GetProfileResponseCopyWith<$R, $In extends GetProfileResponse,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  DataCopyWith<$R, Data, Data>? get data;
  ListCopyWith<$R, dynamic, ObjectCopyWith<$R, dynamic, dynamic>>? get error;
  $R call({Data? data, String? message, List<dynamic>? error, int? status});
  GetProfileResponseCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _GetProfileResponseCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, GetProfileResponse, $Out>
    implements GetProfileResponseCopyWith<$R, GetProfileResponse, $Out> {
  _GetProfileResponseCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<GetProfileResponse> $mapper =
      GetProfileResponseMapper.ensureInitialized();
  @override
  DataCopyWith<$R, Data, Data>? get data =>
      $value.data?.copyWith.$chain((v) => call(data: v));
  @override
  ListCopyWith<$R, dynamic, ObjectCopyWith<$R, dynamic, dynamic>>? get error =>
      $value.error != null
          ? ListCopyWith($value.error!,
              (v, t) => ObjectCopyWith(v, $identity, t), (v) => call(error: v))
          : null;
  @override
  $R call(
          {Object? data = $none,
          Object? message = $none,
          Object? error = $none,
          Object? status = $none}) =>
      $apply(FieldCopyWithData({
        if (data != $none) #data: data,
        if (message != $none) #message: message,
        if (error != $none) #error: error,
        if (status != $none) #status: status
      }));
  @override
  GetProfileResponse $make(CopyWithData data) => GetProfileResponse(
      data: data.get(#data, or: $value.data),
      message: data.get(#message, or: $value.message),
      error: data.get(#error, or: $value.error),
      status: data.get(#status, or: $value.status));

  @override
  GetProfileResponseCopyWith<$R2, GetProfileResponse, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _GetProfileResponseCopyWithImpl($value, $cast, t);
}
