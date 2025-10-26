import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:login_sinup_ui/core/httpInterceptor/http_interceptor.dart';
import 'package:login_sinup_ui/data/datasources/api_domain.dart';
import 'package:login_sinup_ui/data/responses/check_users.dart';

class RegisterRepository {
  static Future<CustomerResponse> checkUser(String phoneNumber) async {
    try {
      var url =
          "${ApiConstants.registerUsers}/api/v1/customer/retail/check/by/phone/$phoneNumber";
      // ignore: unused_local_variable
      final  headers =  await HeaderInterceptor.getHeaders();
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'username': 'jeff',
          'entityId': '0002',
        },
      );

      if (response.statusCode == 200) {
        return CustomerResponse.fromJson(jsonDecode(response.body));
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

  static Future<CustomerResponse> registerUser({
    required String firstName,
    required String phoneNumber,
    required String lastName,
    required String memberCode,
    required String nationalId,
    required String email,
    required String entityId,
    required String password,
  }) async {
    try {
      var url = "${ApiConstants.baseUrl}/usersCustomers/signup";
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'username': 'jeff',
          'entityId': entityId,
        },
        body: jsonEncode({
          'firstName': firstName,
          'lastName': lastName,
          'phoneNo': phoneNumber,
          'entityId': entityId,
          'username': nationalId,
          'memberCode': memberCode,
          'email': email,
          'password': password,
        }),
      );



      if (response.statusCode == 200) {
        return CustomerResponse.fromJson(jsonDecode(response.body));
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
}
