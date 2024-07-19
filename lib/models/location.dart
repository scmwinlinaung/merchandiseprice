import '../common/utils/date_formation.dart';

class Location {
  final String id;
  final String state;
  final String district;
  final String subdistrict;
  final String city;
  final DateTime createdDatetime;
  final DateTime modifiedDatetime;

  Location(
      {required this.id,
      required this.state,
      required this.district,
      required this.subdistrict,
      required this.city,
      required this.createdDatetime,
      required this.modifiedDatetime});
  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
        id: json["id"] ?? "",
        state: json["state"] ?? "",
        district: json["district"] ?? "",
        subdistrict: json["subdistrict"] ?? "",
        city: json["city"] ?? "",
        createdDatetime: DateFormation()
            .convertStringToYYYYMMDDHHMMSS(json["created_datetime"] ?? ""),
        modifiedDatetime: DateFormation()
            .convertStringToYYYYMMDDHHMMSS(json["modified_datetime"] ?? ""));
  }
}
