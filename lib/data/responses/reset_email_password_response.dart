class ResetPasswordResponse {
  final String? message;
  final Entity? entity;
  final int? statusCode;

  ResetPasswordResponse({
    this.message,
    this.entity,
    this.statusCode,
  });

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) {
    Entity? entity;

    if (json['entity'] != null && json['entity'] is Map<String, dynamic>) {
      entity = Entity.fromJson(json['entity'] as Map<String, dynamic>);
    } else {
      entity = null; // covers case when it's "" or not a Map
    }

    return ResetPasswordResponse(
      message: json['message'] as String?,
      entity: entity,
      statusCode: json['statusCode'] is int
          ? json['statusCode'] as int
          : int.tryParse(json['statusCode']?.toString() ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'entity': entity?.toJson(),
      'statusCode': statusCode,
    };
  }
}

class Entity {
  final int? sn;
  final String? entityId;
  final String? username;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phoneNo;
  final String? memberCode;
  final String? isSystemGenPassword;
  final String? solCode;
  final bool? isAcctActive;
  final String? firstLogin;
  final bool? isAcctLocked;
  final int? loginAttempts;
  final String? postedTime;
  final String? deletedFlag;

  Entity({
    this.sn,
    this.entityId,
    this.username,
    this.firstName,
    this.lastName,
    this.email,
    this.phoneNo,
    this.memberCode,
    this.isSystemGenPassword,
    this.solCode,
    this.isAcctActive,
    this.firstLogin,
    this.isAcctLocked,
    this.loginAttempts,
    this.postedTime,
    this.deletedFlag,
  });

  factory Entity.fromJson(Map<String, dynamic> json) {
    return Entity(
      sn: json['sn'] is int
          ? json['sn'] as int
          : int.tryParse(json['sn']?.toString() ?? ''),
      entityId: json['entityId']?.toString(),
      username: json['username']?.toString(),
      firstName: json['firstName']?.toString(),
      lastName: json['lastName']?.toString(),
      email: json['email']?.toString(),
      phoneNo: json['phoneNo']?.toString(),
      memberCode: json['memberCode']?.toString(),
      isSystemGenPassword: json['isSystemGenPassword']?.toString(),
      solCode: json['solCode']?.toString(),
      isAcctActive: json['isAcctActive'] is bool
          ? json['isAcctActive'] as bool
          : (json['isAcctActive']?.toString().toLowerCase() == 'true'),
      firstLogin: json['firstLogin']?.toString(),
      isAcctLocked: json['isAcctLocked'] is bool
          ? json['isAcctLocked'] as bool
          : (json['isAcctLocked']?.toString().toLowerCase() == 'true'),
      loginAttempts: json['loginAttempts'] is int
          ? json['loginAttempts'] as int
          : int.tryParse(json['loginAttempts']?.toString() ?? ''),
      postedTime: json['postedTime']?.toString(),
      deletedFlag: json['deletedFlag']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sn': sn,
      'entityId': entityId,
      'username': username,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phoneNo': phoneNo,
      'memberCode': memberCode,
      'isSystemGenPassword': isSystemGenPassword,
      'solCode': solCode,
      'isAcctActive': isAcctActive,
      'firstLogin': firstLogin,
      'isAcctLocked': isAcctLocked,
      'loginAttempts': loginAttempts,
      'postedTime': postedTime,
      'deletedFlag': deletedFlag,
    };
  }
}
