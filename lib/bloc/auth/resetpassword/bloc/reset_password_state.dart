part of 'reset_password_bloc.dart';

@immutable
sealed class ResetPasswordState {}

final class ResetPasswordInitial extends ResetPasswordState {}
final  class ResetPasswordActionState extends ResetPasswordState{}
final  class ReserPasswordLoadingState  extends  ResetPasswordActionState{}
final  class  ResetPasswordSuccessState   extends ResetPasswordActionState{
  final  ResetPasswordResponse resetPasswordResponse;

  ResetPasswordSuccessState({required this.resetPasswordResponse});
}
final  class  ResetPasswordSuccessState2   extends ResetPasswordActionState{
  ResetPasswordSuccessState2(resetPasswordResponseEntity);
  
}
final  class  ResetPasswordErrorState   extends ResetPasswordActionState{
  final  String error;

  ResetPasswordErrorState({required this.error});
}

