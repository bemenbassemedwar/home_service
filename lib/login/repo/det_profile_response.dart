import 'package:dart_mappable/dart_mappable.dart';

import 'data.dart';
part 'det_profile_response.mapper.dart';

@MappableClass()
class GetProfileResponse with GetProfileResponseMappable {
  @MappableClass()
  Data? data;

  String? message;
  List<dynamic>? error;
  int? status;

  GetProfileResponse({this.data, this.message, this.error, this.status});
}
