import 'package:dart_mappable/dart_mappable.dart';
part 'user_model_response.mapper.dart';

@MappableClass()
class UserModelResponse with UserModelResponseMappable {
  final String? token;

  final String? name;
  final String? email;

  UserModelResponse({this.token, this.name, this.email});
}
