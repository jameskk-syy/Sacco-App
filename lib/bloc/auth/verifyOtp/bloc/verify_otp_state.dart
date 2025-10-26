part of 'verify_otp_bloc.dart';

@immutable
sealed class VerifyOtpState {}

final class VerifyOtpInitial extends VerifyOtpState {}
final class VerifyOtpActionState extends VerifyOtpState{}
final  class VerifyOtpLoadingState  extends VerifyOtpActionState{}
final  class VerifyOtpSuccessState extends VerifyOtpActionState {}
final  class VerifyOtpErrorState extends VerifyOtpActionState {
  final  String message;

  VerifyOtpErrorState({required this.message});
}
