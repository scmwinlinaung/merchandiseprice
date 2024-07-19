import 'package:dio/dio.dart';

import '../common/utils/app_config.dart';

class AppService {
  final dio = Dio();
  Future<String> generateToken() async {
    final result = await dio.get("${AppConfig.shared.apiHttp}/generateToken");
    return result.data["token"] as String;
  }
}
