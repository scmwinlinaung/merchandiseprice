import 'package:dio/dio.dart';
import '../common/utils/app_config.dart';

class ChartService {
  final dio = Dio();

  Future<List<String>> retrieveItemName() async {
    final result = await dio.get("${AppConfig.shared.apiHttp}/item_name");

    return (result.data as Iterable).map((e) => e["name"].toString()).toList();
  }
}
