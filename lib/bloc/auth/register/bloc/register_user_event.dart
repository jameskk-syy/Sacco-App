part of 'register_user_bloc.dart';

@immutable
sealed class RegisterUserEvent {}
class CheckRegisteredUsers extends RegisterUserEvent{
  final String phoneNumber;
  CheckRegisteredUsers({required this.phoneNumber});
}

class RegisterUsers extends RegisterUserEvent {
 final  String firstName;
 final  String  memberCode;
 final  String lastName;
 final  String phoneNumber;
 final String email;
 final String nationalId;
 final String entityId;
 final String password;
  RegisterUsers({
    required this.firstName,
    required this.phoneNumber,
    required this.lastName,
    required this.nationalId,
    required this.memberCode,
    required this.entityId,
    required this.email,
    required this.password,
  });
}

