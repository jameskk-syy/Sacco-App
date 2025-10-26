class LoginResponse {
  final String message;
  final int statusCode;
  final Map<String, dynamic> entity;

  LoginResponse({
    required this.message,
    required this.entity,
    required this.statusCode,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      message: json['message'],
      statusCode: json['statusCode'],
      entity: json['entity'] is Map<String, dynamic> ? json['entity'] : {},
    );
  }
}
