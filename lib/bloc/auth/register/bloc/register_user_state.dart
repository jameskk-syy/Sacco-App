part of 'register_user_bloc.dart';

@immutable
sealed class RegisterUserState {}

final class RegisterUserInitial extends RegisterUserState {}
final class RegisterUserActionState extends RegisterUserState{}
final class RegisterUserLoadingState extends RegisterUserState {}
final class RegisterUserSuccessState extends RegisterUserActionState {
  final CustomerResponse response;
  RegisterUserSuccessState(this.response);
}
final class RegisterUserFailureState extends RegisterUserState {
  final String error;

  RegisterUserFailureState(this.error);
}
final class RegisterUserRegisteredState extends RegisterUserActionState {
 final CustomerResponse response;

  RegisterUserRegisteredState({required this.response});

}
final class RegisterUserRegisteredStateError extends RegisterUserActionState {
  final String message;

  RegisterUserRegisteredStateError(this.message);
}


