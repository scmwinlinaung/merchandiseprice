import 'package:myanmarmarketprice/models/base_model.dart';

import '../common/utils/date_formation.dart';

class Location extends BaseModel {
  final String state;
  final String district;
  final String subdistrict;
  final String city;
  Location(
      {required super.id,
      required this.state,
      required this.district,
      required this.subdistrict,
      required this.city,
      required super.createdDatetime,
      required super.modifiedDatetime});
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
