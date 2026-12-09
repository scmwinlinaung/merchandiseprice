import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:myanmarmarketprice/constants/app_constant.dart';

import '../common/utils/app_config.dart';

class AppService {
  final dio = Dio();
  Future<String> generateToken() async {
    try {
      print("Generating token...");
      final result = await dio.get("${AppConfig.shared.apiHttp}/generateToken");
      print("result.data[] = ${result.data["token"]} ");

      // Persist both tokens; the refresh token keeps the session alive across
      // app restarts and lets the interceptor recover from 401s.
      final box = Hive.box(AppConstant.hiveBoxName);
      box.put(AppConstant.jwtSecureToken, result.data["token"]);
      box.put(AppConstant.jwtRefreshToken, result.data["refreshToken"]);
      return result.data["token"] as String;
    } catch (e) {
      print("Error generating token: $e");
      return "";
    }
  }

  /// Exchanges the stored refresh token for a fresh access + refresh pair.
  /// Returns the new access token, or null when there is no stored refresh
  /// token or the API rejects it (caller falls back to [generateToken]).
  Future<String?> refreshToken() async {
    try {
      final box = Hive.box(AppConstant.hiveBoxName);
      final stored = box.get(AppConstant.jwtRefreshToken);
      if (stored == null || stored.toString().isEmpty) {
        return null;
      }
      final result = await dio.post(
        "${AppConfig.shared.apiHttp}/refreshToken",
        data: {"refreshToken": stored.toString()},
      );
      final token = result.data["token"];
      final newRefresh = result.data["refreshToken"];
      if (token == null || token.toString().isEmpty) {
        return null;
      }
      box.put(AppConstant.jwtSecureToken, token);
      if (newRefresh != null) {
        box.put(AppConstant.jwtRefreshToken, newRefresh);
      }
      return token as String;
    } catch (e) {
      print("Error refreshing token: $e");
      return null;
    }
  }
}
