import '../common/utils/date_formation.dart';

class BaseModel {
  final String id;
  final DateTime createdDatetime;
  final DateTime modifiedDatetime;

  BaseModel(
      {required this.id,
      required this.createdDatetime,
      required this.modifiedDatetime});
  // Add a fromJson method if needed for the base model
  factory BaseModel.fromJson(Map<String, dynamic> json) {
    return BaseModel(
      id: json["id"] ?? "",
      createdDatetime: DateFormation()
          .convertStringToYYYYMMDDHHMMSS(json["createdDatetime"] ?? ""),
      modifiedDatetime: DateFormation()
          .convertStringToYYYYMMDDHHMMSS(json["modifiedDatetime"] ?? ""),
    );
  }
}
