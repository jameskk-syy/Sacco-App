class EntitiesResponse {
  final String? message;
  final List<Entity>? entity;
  final int? statusCode;

  EntitiesResponse({
    this.message,
    this.entity,
    this.statusCode,
  });

  factory EntitiesResponse.fromJson(Map<String, dynamic> json) {
    return EntitiesResponse(
      message: json['message'] ?? "No message provided",
      entity: (json['entity'] as List<dynamic>?)
          ?.map((e) => Entity.fromJson(e))
          .toList(),
      statusCode: json['statusCode'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "entity": entity?.map((e) => e.toJson()).toList(),
      "statusCode": statusCode,
    };
  }
}

class Entity {
  final String? entityName;
  final String? phoneNumber;
  final String? entityId;
  final String? customTitlebarBg;
  final String? customSidebarBg;
  final  String? saccoImage;

  Entity({
    this.entityName,
    this.phoneNumber,
    this.entityId,
    this.customTitlebarBg,
    this.customSidebarBg,
    this.saccoImage,
  });

  factory Entity.fromJson(Map<String, dynamic> json) {
    return Entity(
      entityName: json['entityName'] ?? "Unknown",
      phoneNumber: json['phoneNumber'] ?? "N/A",
      entityId: json['entityId'] ?? "",
      customTitlebarBg: json['customTitlebarBg'] ?? "#ffffff",
      customSidebarBg: json['customSidebarBg'] ?? "#ffffff",
      saccoImage: json['saccoLogo'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "entityName": entityName,
      "phoneNumber": phoneNumber,
      "entityId": entityId,
      "customTitlebarBg": customTitlebarBg,
      "customSidebarBg": customSidebarBg,
      "saccoImage": saccoImage,
    };
  }
}
