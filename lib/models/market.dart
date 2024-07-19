import '../common/utils/date_formation.dart';

class Market {
  final String id;
  final String name;
  final String description;
  final DateTime createdDatetime;
  final DateTime modifiedDatetime;

  Market(
      {required this.id,
      required this.name,
      required this.description,
      required this.createdDatetime,
      required this.modifiedDatetime});

  factory Market.fromJson(Map<String, dynamic> json) {
    return Market(
        id: json["id"] ?? "",
        name: json["name"] ?? "",
        description: json["description"] ?? "",
        createdDatetime: DateFormation()
            .convertStringToYYYYMMDDHHMMSS(json["createdDatetime"] ?? ""),
        modifiedDatetime: DateFormation()
            .convertStringToYYYYMMDDHHMMSS(json["modifiedDatetime"] ?? ""));
  }
}
