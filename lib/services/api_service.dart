import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:myanmarmarketprice/constants/app_constant.dart';
import 'package:myanmarmarketprice/services/app_service.dart';

// Shared across service instances so parallel 401s don't each trigger a refresh.
bool _refreshingToken = false;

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
      onError: (error, handler) async {
        print("ApiService: Request failed - ${error.message}");
        print("ApiService: Response status: ${error.response?.statusCode}");
        print("ApiService: Response data: ${error.response?.data}");

        // Access token expired (or invalidated): refresh it once and retry the
        // original request with the new token. Falls back to a full token
        // generation when there is no usable refresh token.
        final statusCode = error.response?.statusCode;
        final path = error.requestOptions.path;
        final alreadyRetried = error.requestOptions.extra["tokenRetried"] == true;
        if (statusCode == 401 &&
            !alreadyRetried &&
            !_refreshingToken &&
            !path.contains("generateToken") &&
            !path.contains("refreshToken")) {
          _refreshingToken = true;
          try {
            final appService = AppService();
            final newToken = await appService.refreshToken() ?? await appService.generateToken();
            if (newToken.isNotEmpty) {
              final options = error.requestOptions;
              options.headers[AppConstant.apiHeaderKey] = newToken;
              options.extra["tokenRetried"] = true;
              try {
                final response = await _dio.fetch(options);
                return handler.resolve(response);
              } catch (retryError) {
                print("ApiService: Retry after token refresh failed - $retryError");
              }
            }
          } finally {
            _refreshingToken = false;
          }
        }
        return handler.next(error);
      },
    ));
  }

  Dio get dio => _dio;
}
