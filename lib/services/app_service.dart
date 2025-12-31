import 'package:dio/dio.dart';

import '../common/utils/app_config.dart';

class AppService {
  final dio = Dio();
  Future<String> generateToken() async {
    try {
      print("Generating token...");
      final result = await dio.get("${AppConfig.shared.apiHttp}/generateToken");
      print("result.data[] = ${result.data["token"]} ");
      return result.data["token"] as String;
    } catch (e) {
      print("Error generating token: $e");
      return "";
    }
  }
}
