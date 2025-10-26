import 'dart:async';

// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:login_sinup_ui/data/repositories/auth_repo.dart';
import 'package:login_sinup_ui/data/responses/login_response.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'logins_event.dart';
part 'logins_state.dart';

class LoginsBloc extends Bloc<LoginsEvent, LoginsState> {
   bool isPasswordVisible = false; 
  LoginsBloc() : super(LoginsInitial()) {
    on<LoginButtonClickEvent>(loginButtonClickEvent);
    on<LoginNavigateToResetPasswordEvent>(loginNavigateToResetPasswordEvent);
    on<LoginTogglePasswordEvent>(loginTogglePasswordEvent);
    on<ResetLoginEvent>((event, emit) {
     emit(LoginsInitial());
});
  }
  
Future<void> loginButtonClickEvent(
    LoginButtonClickEvent event, Emitter<LoginsState> emit) async {
    // ignore: no_leading_underscores_for_local_identifiers
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  emit(LoginLoadingState());
  try {
    final username = event.username;
    final password = event.password;

    final loginResponse = await LoginRepository.login(username, password);
    final entity = loginResponse.entity;

   
    if (loginResponse.statusCode == 200) {
      // Safely extract fields
      final String token = entity['token'] ?? '';
      final String username = entity['username'] ?? '';
      final String email = entity['email'] ?? '';
      final String firstName = entity['firstName'] ?? '';
      final String lastName = entity['lastName'] ?? '';
      final String name = '$firstName $lastName';
      final String nationalId = entity['nationalId'] ?? 'N/A'; // fallback if missing
      // final String entityId = entity['entityId'] ?? '';
     // ignore: unused_local_variable
     final String phoneNumber = entity.containsKey('phoneNo') && entity['phoneNo'] != null
    ? entity['phoneNo']
    : '';



      // Save to SharedPreferencesi
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);
      await prefs.setString('username', username);
      await prefs.setString('email', email);
      await prefs.setString('name', name);
      await prefs.setString('nationalId', nationalId);
      await prefs.setString('firstName', firstName);
       await prefs.setString('lastName', lastName);
      // await prefs.setString('entityId', entityId);
      await prefs.setString('phoneNumber', phoneNumber);

      await _storage.write(key: 'token', value: token);



      emit(LoginSuccessful(loginResponse: loginResponse, email: email, username: username));
      print("my   login  rep ${loginResponse.entity.entries}");

    } else {
      print("my   login  rep ${loginResponse.message}");
      emit(LoginErrorState(error: loginResponse.message));
    }
  } catch (e) {
    emit(LoginErrorState(error: "something wrong happened"));
  }
}


  FutureOr<void> loginNavigateToResetPasswordEvent(LoginNavigateToResetPasswordEvent event, Emitter<LoginsState> emit) {
  }

  FutureOr<void> loginTogglePasswordEvent(LoginTogglePasswordEvent event, Emitter<LoginsState> emit) {
    isPasswordVisible = !isPasswordVisible;
    emit(LoginTogglePasswordState(isPasswordVisible));
  }

}
