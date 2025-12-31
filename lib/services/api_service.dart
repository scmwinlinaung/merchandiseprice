import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:myanmarmarketprice/constants/app_constant.dart';

abstract class ApiService {
  final Dio _dio = Dio();

  ApiService() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final box = Hive.box(AppConstant.hiveBoxName);
        final token = box.get(AppConstant.jwtSecureToken);
        if (token != null && token.toString().isNotEmpty) {
          print("ApiService: Adding token to request: ${token.toString().substring(0, 20)}...");
          options.headers[AppConstant.apiHeaderKey] = token;
        } else {
          print("ApiService: WARNING - No token found in Hive storage!");
        }
        print("ApiService: Request URL: ${options.uri}");
        return handler.next(options);
      },
      onError: (error, handler) {
        print("ApiService: Request failed - ${error.message}");
        print("ApiService: Response status: ${error.response?.statusCode}");
        print("ApiService: Response data: ${error.response?.data}");
        return handler.next(error);
      },
    ));
  }

  Dio get dio => _dio;
}
