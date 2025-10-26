// ignore_for_file: file_names

class ResetPasswordResponseEntity {
  final String message;
  final Entity? entity;
  final int statusCode;

  ResetPasswordResponseEntity({
    required this.message,
    this.entity,
    required this.statusCode,
  });

  factory ResetPasswordResponseEntity.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return ResetPasswordResponseEntity(
        message: "",
        entity: null,
        statusCode: 0,
      );
    }
    return ResetPasswordResponseEntity(
      message: json['message'] ?? "",
      entity: json['entity'] != null ? Entity.fromJson(json['entity']) : null,
      statusCode: json['statusCode'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "entity": entity?.toJson(),
      "statusCode": statusCode,
    };
  }

  bool get isSuccess => statusCode == 200;
}

class Entity {
  final int sn;
  final String entityId;
  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNo;
  final String memberCode;
  final String isSystemGenPassword;
  final String? solCode; // ✅ Nullable
  final bool isAcctActive;
  final String firstLogin;
  final bool isAcctLocked;
  final int loginAttempts;
  final String postedTime;
  final String deletedFlag;

  Entity({
    required this.sn,
    required this.entityId,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNo,
    required this.memberCode,
    required this.isSystemGenPassword,
    this.solCode,
    required this.isAcctActive,
    required this.firstLogin,
    required this.isAcctLocked,
    required this.loginAttempts,
    required this.postedTime,
    required this.deletedFlag,
  });

  factory Entity.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return Entity(
        sn: 0,
        entityId: "",
        username: "",
        firstName: "",
        lastName: "",
        email: "",
        phoneNo: "",
        memberCode: "",
        isSystemGenPassword: "N",
        solCode: null,
        isAcctActive: false,
        firstLogin: "N",
        isAcctLocked: false,
        loginAttempts: 0,
        postedTime: "",
        deletedFlag: "N",
      );
    }

    return Entity(
      sn: json['sn'] ?? 0,
      entityId: json['entityId'] ?? "",
      username: json['username'] ?? "",
      firstName: json['firstName'] ?? "",
      lastName: json['lastName'] ?? "",
      email: json['email'] ?? "",
      phoneNo: json['phoneNo'] ?? "",
      memberCode: json['memberCode'] ?? "",
      isSystemGenPassword: json['isSystemGenPassword'] ?? "N",
      solCode: json['solCode'], // can be null
      isAcctActive: json['isAcctActive'] ?? false,
      firstLogin: json['firstLogin'] ?? "N",
      isAcctLocked: json['isAcctLocked'] ?? false,
      loginAttempts: json['loginAttempts'] ?? 0,
      postedTime: json['postedTime'] ?? "",
      deletedFlag: json['deletedFlag'] ?? "N",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "sn": sn,
      "entityId": entityId,
      "username": username,
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "phoneNo": phoneNo,
      "memberCode": memberCode,
      "isSystemGenPassword": isSystemGenPassword,
      "solCode": solCode,
      "isAcctActive": isAcctActive,
      "firstLogin": firstLogin,
      "isAcctLocked": isAcctLocked,
      "loginAttempts": loginAttempts,
      "postedTime": postedTime,
      "deletedFlag": deletedFlag,
    };
  }
}
