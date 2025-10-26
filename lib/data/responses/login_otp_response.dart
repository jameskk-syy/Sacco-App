class OtpResponse {
  final String message;
  final Object? entity; // nullable type
  final int statusCode;

  OtpResponse({
    required this.message,
    this.entity,
    required this.statusCode,
  });

  factory OtpResponse.fromJson(Map<String, dynamic> json) {
    return OtpResponse(
      message: json['message'] ?? '',
      entity: json['entity'], // could be null
      statusCode: json['statusCode'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'entity': entity,
      'statusCode': statusCode,
    };
  }
}
