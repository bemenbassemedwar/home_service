// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'onboarding_model.dart';

class OnboardingModelMapper extends ClassMapperBase<OnboardingModel> {
  OnboardingModelMapper._();

  static OnboardingModelMapper? _instance;
  static OnboardingModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = OnboardingModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'OnboardingModel';

  static String _$title(OnboardingModel v) => v.title;
  static const Field<OnboardingModel, String> _f$title =
      Field('title', _$title);
  static String _$description(OnboardingModel v) => v.description;
  static const Field<OnboardingModel, String> _f$description =
      Field('description', _$description);
  static String _$image(OnboardingModel v) => v.image;
  static const Field<OnboardingModel, String> _f$image =
      Field('image', _$image);

  @override
  final MappableFields<OnboardingModel> fields = const {
    #title: _f$title,
    #description: _f$description,
    #image: _f$image,
  };

  static OnboardingModel _instantiate(DecodingData data) {
    return OnboardingModel(
        title: data.dec(_f$title),
        description: data.dec(_f$description),
        image: data.dec(_f$image));
  }

  @override
  final Function instantiate = _instantiate;

  static OnboardingModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<OnboardingModel>(map);
  }

  static OnboardingModel fromJson(String json) {
    return ensureInitialized().decodeJson<OnboardingModel>(json);
  }
}

mixin OnboardingModelMappable {
  String toJson() {
    return OnboardingModelMapper.ensureInitialized()
        .encodeJson<OnboardingModel>(this as OnboardingModel);
  }

  Map<String, dynamic> toMap() {
    return OnboardingModelMapper.ensureInitialized()
        .encodeMap<OnboardingModel>(this as OnboardingModel);
  }

  OnboardingModelCopyWith<OnboardingModel, OnboardingModel, OnboardingModel>
      get copyWith => _OnboardingModelCopyWithImpl(
          this as OnboardingModel, $identity, $identity);
  @override
  String toString() {
    return OnboardingModelMapper.ensureInitialized()
        .stringifyValue(this as OnboardingModel);
  }

  @override
  bool operator ==(Object other) {
    return OnboardingModelMapper.ensureInitialized()
        .equalsValue(this as OnboardingModel, other);
  }

  @override
  int get hashCode {
    return OnboardingModelMapper.ensureInitialized()
        .hashValue(this as OnboardingModel);
  }
}

extension OnboardingModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, OnboardingModel, $Out> {
  OnboardingModelCopyWith<$R, OnboardingModel, $Out> get $asOnboardingModel =>
      $base.as((v, t, t2) => _OnboardingModelCopyWithImpl(v, t, t2));
}

abstract class OnboardingModelCopyWith<$R, $In extends OnboardingModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? title, String? description, String? image});
  OnboardingModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _OnboardingModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, OnboardingModel, $Out>
    implements OnboardingModelCopyWith<$R, OnboardingModel, $Out> {
  _OnboardingModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<OnboardingModel> $mapper =
      OnboardingModelMapper.ensureInitialized();
  @override
  $R call({String? title, String? description, String? image}) =>
      $apply(FieldCopyWithData({
        if (title != null) #title: title,
        if (description != null) #description: description,
        if (image != null) #image: image
      }));
  @override
  OnboardingModel $make(CopyWithData data) => OnboardingModel(
      title: data.get(#title, or: $value.title),
      description: data.get(#description, or: $value.description),
      image: data.get(#image, or: $value.image));

  @override
  OnboardingModelCopyWith<$R2, OnboardingModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _OnboardingModelCopyWithImpl($value, $cast, t);
}
