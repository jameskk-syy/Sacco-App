part of 'verify_otp_bloc.dart';

@immutable
sealed class VerifyOtpEvent {}
final  class VerifyOtp extends VerifyOtpEvent{
  final  String username;
  final  String  otp;
  

  VerifyOtp({required this.username, required this.otp});
  
}
