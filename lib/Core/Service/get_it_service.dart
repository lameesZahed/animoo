import 'package:animoo/Core/Database/dio_service.dart';
import 'package:animoo/Core/Extensions/get_it_extensions.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
  final getIt = GetIt.instance;
  void setUpGetIt(){
    getIt.registerLazySingleton<Dio>(()=>Dio());
    getIt.registerLazySingleton<DioService>(()=>DioService(getIt.dio));

  }

