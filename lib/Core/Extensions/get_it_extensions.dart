import 'package:animoo/Core/Database/dio_service.dart';
import 'package:animoo/Core/Service/get_it_service.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

extension GetItExtensions on GetIt{
  DioService get dioService => getIt<DioService>();
  Dio get dio => getIt<Dio>();
}