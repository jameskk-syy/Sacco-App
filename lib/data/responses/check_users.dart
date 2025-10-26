class CustomerResponse {
  final String message;
  final CustomerEntity entity;
  final int statusCode;

  CustomerResponse({
    required this.message,
    required this.entity,
    required this.statusCode,
  });

  factory CustomerResponse.fromJson(Map<String, dynamic> json) {
    return CustomerResponse(
      message: json['message'],
      entity: json['entity'] is Map<String, dynamic>
        ? CustomerEntity.fromJson(json['entity'])
        : CustomerEntity.empty(),
      statusCode: json['statusCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'entity': entity.toJson(),
      'statusCode': statusCode,
    };
  }
}

class CustomerEntity {
  final String customerCode;
  final String entityId;
  final String firstName;
  final String middleName;
  final String lastName;
  final String nationalId;
  final String branchCode;
  final String email;
  final String phone;

  CustomerEntity({
    required this.customerCode,
    required this.entityId,
    required this.firstName,
    required this.middleName,
    required this.nationalId,
    required this.lastName,
    required this.branchCode,
    required this.email,
    required this.phone,
  });

  static CustomerEntity empty() {
    return CustomerEntity(
      customerCode: '',
      entityId: '',
      firstName: '',
      middleName: '',
      lastName: '',
      nationalId: '',
      branchCode: '',
      email: '',
      phone: '',
    );
  }

  factory CustomerEntity.fromJson(Map<String, dynamic> json) {
    return CustomerEntity(
      customerCode: json['customerCode'] ?? '',
      entityId: json['entityId'] ?? '',
      firstName: json['firstName'] ?? '',
      middleName: json['middleName'] ?? '',
      lastName: json['lastName'] ?? '',
      branchCode: json['branchCode'] ?? '',
      nationalId: json['nationalId'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'customerCode': customerCode,
      'entityId': entityId,
      'firstName': firstName,
      'middleName': middleName,
      'lastName': lastName,
      'nationalId': nationalId,
      'branchCode': branchCode,
      'email': email,
      'phone': phone,
    };
  }
}
