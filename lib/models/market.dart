class Market {
  final String id;
  final String name;
  final String description;
  final String createdDatetime;
  final String modifiedDatetime;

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
        createdDatetime: json["created_datetime"] ?? "",
        modifiedDatetime: json["modified_datetime"] ?? "");
  }
}
