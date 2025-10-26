import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:login_sinup_ui/data/datasources/api_domain.dart';
import 'package:login_sinup_ui/data/responses/entities.dart';
import 'package:login_sinup_ui/data/responses/login_otp_response.dart';
import 'package:login_sinup_ui/data/responses/login_response.dart';
import 'package:login_sinup_ui/data/responses/resetPasswordResponse.dart';
import 'package:login_sinup_ui/data/responses/reset_email_password_response.dart';

class LoginRepository {
  static Future<LoginResponse> login(String username, String password) async {
    try {
      var url = Uri.parse("${ApiConstants.baseUrl}/usersCustomers/signin");
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );


      if (response.statusCode == 200) {
        return LoginResponse.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 401) {
        final error = jsonDecode(response.body);
        throw error['message'] ?? 'Failed to reset password';
      } else {
        final error = jsonDecode(response.body);
        throw error['message'] ?? 'Failed to reset password';
      }
    } catch (error) {
      rethrow;
    }
  }

  // Verify OTP
  static Future<OtpResponse> verifyLoginOtp(String username, String otp) async {
    final FlutterSecureStorage storage = const FlutterSecureStorage();
    try {
      print("username $username");
      String? token = await storage.read(key: 'token');
      var url = Uri.parse(
        "${ApiConstants.baseUrl}/usersCustomers/otp/verify?otpCode=$otp&username=$username",
      );


      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );


      if (response.statusCode == 200) {
        return OtpResponse.fromJson(jsonDecode(response.body));
      } else {
        final error = jsonDecode(response.body);
        throw error['message'] ?? 'OTP verification failed';
      }
    } catch (error) {
      rethrow;
    }
  }

  static Future<EntitiesResponse> getUserEntity(String phoneNumber) async {
    try {
      var url = Uri.parse(
        "${ApiConstants.baseUrl}/usersCustomers/get/user/customer/saccos?phoneNumber=$phoneNumber",
      );
      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );


      if (response.statusCode == 200) {
        return EntitiesResponse.fromJson(jsonDecode(response.body));
      } else {
        final error = jsonDecode(response.body);
        throw error['message'] ?? 'no  sacco  found';
      }
    } catch (error) {
      rethrow;
    }
  }

  static Future<ResetPasswordResponse> sendResetPasswordOtp(
    String emailAddress,
  ) async {
    try {
      var url = Uri.parse(
        "${ApiConstants.baseUrl}/usersCustomers/send/otp?email=$emailAddress",
      );
      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        return ResetPasswordResponse.fromJson(jsonDecode(response.body));
      } else {
        final error = jsonDecode(response.body);
        throw error['message'] ?? 'no otp sent';
      }
    } catch (error) {
      rethrow;
    }
  }

static Future<ResetPasswordResponseEntity> changePassword(
  String confirmPassword,
  String password,
  String emailAddress,
) async {
  try {
    var url = Uri.parse(
      "${ApiConstants.baseUrl}/usersCustomers/forgot-password",
    );
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "confirmPassword": confirmPassword,
        "password": password,
        "emailAddress": emailAddress,
      }),
    );


    if (response.statusCode == 200) {
      return ResetPasswordResponseEntity.fromJson(jsonDecode(response.body));
    } else {
      final error = jsonDecode(response.body);
      throw error['message'] ?? 'reset password failed';
    }
  } catch (error) {
    rethrow;
  }
}
}
