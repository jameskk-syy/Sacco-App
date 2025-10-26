import 'dart:async';

// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:login_sinup_ui/data/repositories/register_user.dart';
import 'package:login_sinup_ui/data/responses/check_users.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';
part 'register_user_event.dart';
part 'register_user_state.dart';

class RegisterUserBloc extends Bloc<RegisterUserEvent, RegisterUserState> {
  RegisterUserBloc() : super(RegisterUserInitial()) {
    on<RegisterUserEvent>((event, emit) {});
    on<CheckRegisteredUsers>(checkRegisteredUsers);
    on<RegisterUsers>(registerUsers);
  }

  FutureOr<void> checkRegisteredUsers(
    CheckRegisteredUsers event,
    Emitter<RegisterUserState> emit,
  ) async {
    emit(RegisterUserLoadingState());
    try {
      CustomerResponse response = await RegisterRepository.checkUser(
        event.phoneNumber,
      );
      if (response.statusCode == 200) {
        emit(RegisterUserSuccessState(response));
      } else {
        emit(RegisterUserRegisteredStateError("User does not exist"));
      }
    } catch (error) {
      emit(RegisterUserRegisteredStateError("Something wrong happened"));
    }
  }

  FutureOr<void> registerUsers(
    RegisterUsers event,
    Emitter<RegisterUserState> emit,
  ) async {
    emit(RegisterUserLoadingState());
    try {
      final CustomerResponse response = await RegisterRepository.registerUser(
        firstName: event.firstName,
        lastName: event.lastName,
        phoneNumber: event.phoneNumber,
        email: event.email,
        nationalId: event.nationalId,
        password: event.password,
        entityId: event.entityId,
        memberCode: event.memberCode,
      );
      if(response.statusCode != 200) {
        emit(RegisterUserRegisteredStateError(response.message));
      }else{
        emit(RegisterUserRegisteredState(response: response));
      }
    } catch (error) {
      emit(RegisterUserFailureState("Registration failed"));
    }
  }
}
