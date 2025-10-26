part of 'reset_password_bloc.dart';

@immutable
sealed class ResetPasswordEvent {}
final  class  ResetPasswordSendOtp extends ResetPasswordEvent{
  final String emailAddress;

  ResetPasswordSendOtp({required this.emailAddress});
  
}
final class ResetPasswordForUser extends ResetPasswordEvent {
  final String confirmPassword;
  final String emailAddress;
  final String password;

  ResetPasswordForUser({
    required this.confirmPassword,
    required this.emailAddress,
    required this.password,
  });
}

