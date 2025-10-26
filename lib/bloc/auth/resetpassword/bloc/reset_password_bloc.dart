import 'dart:async';

// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:login_sinup_ui/data/repositories/auth_repo.dart';
import 'package:login_sinup_ui/data/responses/resetPasswordResponse.dart';
import 'package:login_sinup_ui/data/responses/reset_email_password_response.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  ResetPasswordBloc() : super(ResetPasswordInitial()) {
    on<ResetPasswordEvent>((event, emit) {
     
    });
    on<ResetPasswordSendOtp>(_resetPasswordSendOtp);
    on<ResetPasswordForUser>(_resetPasswordForUser);
  }

  FutureOr<void> _resetPasswordSendOtp(ResetPasswordSendOtp event, Emitter<ResetPasswordState> emit) async{
    emit(ReserPasswordLoadingState());
    try {
       final ResetPasswordResponse resetPasswordResponse =  await LoginRepository.sendResetPasswordOtp(event.emailAddress);
       if(resetPasswordResponse.statusCode == 302){
        emit(ResetPasswordSuccessState(resetPasswordResponse: resetPasswordResponse));
       }
       else{
        emit(ResetPasswordErrorState(error: resetPasswordResponse.message.toString()));
       }
    } catch (e) {
      emit(ResetPasswordErrorState(error: "Something wrong happened"));
    }
  }

  FutureOr<void> _resetPasswordForUser(ResetPasswordForUser event, Emitter<ResetPasswordState> emit) async{
    emit(ReserPasswordLoadingState());
    try {
      final  ResetPasswordResponseEntity resetPasswordResponseEntity =  await LoginRepository.changePassword(event.confirmPassword,event.password,event.emailAddress);
      if(resetPasswordResponseEntity.statusCode == 200){
      emit(ResetPasswordSuccessState2(resetPasswordResponseEntity));
      }
      else{
        emit(ResetPasswordErrorState(error: resetPasswordResponseEntity.message.toString()));
      }
    } catch (e) {
       emit(ResetPasswordErrorState(error: "Something wrong happened"));
    }
  }
}
