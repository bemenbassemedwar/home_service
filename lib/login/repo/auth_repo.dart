import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_service/core/remote/endpoints.dart';
import 'package:home_service/core/request/user_model_params.dart';
import 'package:home_service/core/service/local/app_local_storage.dart';
import 'package:home_service/login/repo/det_profile_response.dart';
import 'package:home_service/login/repo/user_model_response.dart';

import '../../home/services/provider/dio_provider.dart';

class AuthRepo {
  static Future<void> login(
      {required String email, required String password}) async {
    try {
      var response = await DioProvider.post(
          endpoint: AppEndpoints.login,
          data: {'email': email, 'password': password});
      log('-----1-------=');
      if (response.statusCode == 200) {
        final user = UserModelResponseMapper.fromMap(response.data);
        log("User Token: ${user.token}");
        log("User Name: ${user.name}");
      } else {
        log('-------3-------');
      }
    } catch (e) {
      rethrow;
    }
  }

  static Future<UserModelResponse?> register(UserModelParams params) async {
    try {
      log(params.toJson().toString());
      var response = await DioProvider.post(
          endpoint: AppEndpoints.register, data: params.toJson());
      log(response.data.toString());
      // var url = Uri.parse(AppEndpoints.baseUrl + AppEndpoints.register);
      // var response = await http.post(url, body: params.toJson());
      log('-------1--------');
      if (response.statusCode == 201) {
        final user = UserModelResponseMapper.fromMap(response.data);
        return user;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
    }
    return null;
  }

  // static Future<bool> updateProfile(UpdateUserModelParams model) async {
  //   try {
  //     var response = await DioProvider.post(
  //       endpoint: AppEndpoints.updateProfile,
  //       data: FormData.fromMap({
  //         if (model.name != null) "name": model.name,
  //         if (model.phone != null) "phone": model.phone,
  //         if (model.address != null) "address": model.address,
  //         if (model.image != null)
  //           "image": MultipartFile.fromFile(
  //             model.image ?? '',
  //             filename: model.image?.split('/').last,
  //           ),
  //       }),
  //       headers: {
  //         "Authorization":
  //             "Bearer ${AppLocalStorage.getData(AppLocalStorage.token)}"
  //       },
  //     );
  //     if (response.statusCode == 200) {
  //       return true;
  //     } else {
  //       return false;
  //     }
  //   } catch (e) {
  //     return false;
  //   }
  // }
}
