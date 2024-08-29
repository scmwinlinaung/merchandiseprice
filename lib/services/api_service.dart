import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:myanmarmarketprice/constants/app_constant.dart';

abstract class ApiService {
  final Dio _dio = Dio();

  ApiService() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        options.headers[AppConstant.apiHeaderKey] =
            Hive.box(AppConstant.hiveBoxName).get(AppConstant.jwtSecureToken);
        return handler.next(options);
      },
    ));
  }

  Dio get dio => _dio;
}
