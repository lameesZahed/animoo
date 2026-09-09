import 'package:animoo/Core/Database/api_keys.dart';
import 'package:animoo/Core/Database/dio_service.dart';
import 'package:animoo/Core/Errors/error_model.dart';
import 'package:animoo/Core/Extensions/get_it_extensions.dart';
import 'package:animoo/Features/Authentication/Data/Models/user_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../Core/Database/api_consts.dart';
import '../../../../Core/Errors/server_exception.dart';
import '../../../../Core/Service/get_it_service.dart';

class AuthApi{
  Future<Either<ErrorModel,UserModel>> signup({required UserModel user}) async{
    try {
      DioService dioService = getIt.dioService;
      var response = await dioService.post(
          url: ApiConsts.signUpEndpoint,
          body: user.toJson()
      );
      var userData = UserModel.fromJson(response);
      return Right(userData);
    } on ServerException catch (e) {
      return Left(e.errorModel);
    }
  }


  Future<Either<ErrorModel,UserModel>> verification ({required String email, required String code}) async{
    try {
      DioService dioService = getIt.dioService;
      var response = await dioService.post(
          url: ApiConsts.otpEndpoint,
          body: {
            ApiKeys.email : email,
            ApiKeys.code : code,
          }
      );
      var userData = UserModel.fromJson(response);
      return Right(userData);
    } on ServerException catch (e) {
      return Left(e.errorModel);
    }
  }


  Future <Either<ErrorModel,UserModel>>login({required String email, required String password})async{
    try {
      DioService dioService = getIt.dioService;
      var response = await dioService.post(
          url: ApiConsts.logInEndpoint,
          body: {
            ApiKeys.email : email,
            ApiKeys.password : password,
          }
      );
      var userData = UserModel.fromJson(response);
      return Right(userData);
    } on ServerException catch (e) {
      return Left(e.errorModel);
    }

  }

}