// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'data.dart';

class DataMapper extends ClassMapperBase<Data> {
  DataMapper._();

  static DataMapper? _instance;
  static DataMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = DataMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'Data';

  static int? _$id(Data v) => v.id;
  static const Field<Data, int> _f$id = Field('id', _$id, opt: true);
  static String? _$name(Data v) => v.name;
  static const Field<Data, String> _f$name = Field('name', _$name, opt: true);
  static String? _$email(Data v) => v.email;
  static const Field<Data, String> _f$email =
      Field('email', _$email, opt: true);
  static String? _$address(Data v) => v.address;
  static const Field<Data, String> _f$address =
      Field('address', _$address, opt: true);
  static dynamic _$city(Data v) => v.city;
  static const Field<Data, dynamic> _f$city = Field('city', _$city, opt: true);
  static String? _$phone(Data v) => v.phone;
  static const Field<Data, String> _f$phone =
      Field('phone', _$phone, opt: true);
  static bool? _$emailVerified(Data v) => v.emailVerified;
  static const Field<Data, bool> _f$emailVerified =
      Field('emailVerified', _$emailVerified, opt: true);
  static String? _$image(Data v) => v.image;
  static const Field<Data, String> _f$image =
      Field('image', _$image, opt: true);

  @override
  final MappableFields<Data> fields = const {
    #id: _f$id,
    #name: _f$name,
    #email: _f$email,
    #address: _f$address,
    #city: _f$city,
    #phone: _f$phone,
    #emailVerified: _f$emailVerified,
    #image: _f$image,
  };

  static Data _instantiate(DecodingData data) {
    return Data(
        id: data.dec(_f$id),
        name: data.dec(_f$name),
        email: data.dec(_f$email),
        address: data.dec(_f$address),
        city: data.dec(_f$city),
        phone: data.dec(_f$phone),
        emailVerified: data.dec(_f$emailVerified),
        image: data.dec(_f$image));
  }

  @override
  final Function instantiate = _instantiate;

  static Data fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Data>(map);
  }

  static Data fromJson(String json) {
    return ensureInitialized().decodeJson<Data>(json);
  }
}

mixin DataMappable {
  String toJson() {
    return DataMapper.ensureInitialized().encodeJson<Data>(this as Data);
  }

  Map<String, dynamic> toMap() {
    return DataMapper.ensureInitialized().encodeMap<Data>(this as Data);
  }

  DataCopyWith<Data, Data, Data> get copyWith =>
      _DataCopyWithImpl(this as Data, $identity, $identity);
  @override
  String toString() {
    return DataMapper.ensureInitialized().stringifyValue(this as Data);
  }

  @override
  bool operator ==(Object other) {
    return DataMapper.ensureInitialized().equalsValue(this as Data, other);
  }

  @override
  int get hashCode {
    return DataMapper.ensureInitialized().hashValue(this as Data);
  }
}

extension DataValueCopy<$R, $Out> on ObjectCopyWith<$R, Data, $Out> {
  DataCopyWith<$R, Data, $Out> get $asData =>
      $base.as((v, t, t2) => _DataCopyWithImpl(v, t, t2));
}

abstract class DataCopyWith<$R, $In extends Data, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {int? id,
      String? name,
      String? email,
      String? address,
      dynamic city,
      String? phone,
      bool? emailVerified,
      String? image});
  DataCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _DataCopyWithImpl<$R, $Out> extends ClassCopyWithBase<$R, Data, $Out>
    implements DataCopyWith<$R, Data, $Out> {
  _DataCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Data> $mapper = DataMapper.ensureInitialized();
  @override
  $R call(
          {Object? id = $none,
          Object? name = $none,
          Object? email = $none,
          Object? address = $none,
          Object? city = $none,
          Object? phone = $none,
          Object? emailVerified = $none,
          Object? image = $none}) =>
      $apply(FieldCopyWithData({
        if (id != $none) #id: id,
        if (name != $none) #name: name,
        if (email != $none) #email: email,
        if (address != $none) #address: address,
        if (city != $none) #city: city,
        if (phone != $none) #phone: phone,
        if (emailVerified != $none) #emailVerified: emailVerified,
        if (image != $none) #image: image
      }));
  @override
  Data $make(CopyWithData data) => Data(
      id: data.get(#id, or: $value.id),
      name: data.get(#name, or: $value.name),
      email: data.get(#email, or: $value.email),
      address: data.get(#address, or: $value.address),
      city: data.get(#city, or: $value.city),
      phone: data.get(#phone, or: $value.phone),
      emailVerified: data.get(#emailVerified, or: $value.emailVerified),
      image: data.get(#image, or: $value.image));

  @override
  DataCopyWith<$R2, Data, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _DataCopyWithImpl($value, $cast, t);
}
