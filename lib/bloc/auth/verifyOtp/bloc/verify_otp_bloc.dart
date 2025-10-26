import 'dart:async';

// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:login_sinup_ui/data/repositories/auth_repo.dart';
import 'package:login_sinup_ui/data/responses/login_otp_response.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'verify_otp_event.dart';
part 'verify_otp_state.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOtpState> {
  VerifyOtpBloc() : super(VerifyOtpInitial()) {
    on<VerifyOtpEvent>((event, emit) {
    });
    on<VerifyOtp>(_verifyOtpEvent);
  }

  FutureOr<void> _verifyOtpEvent(VerifyOtp event, Emitter<VerifyOtpState> emit) async{
    emit(VerifyOtpLoadingState());
    try {
       final  OtpResponse otpResponse =  await LoginRepository.verifyLoginOtp(event.username, event.otp);
       if(otpResponse.statusCode == 200){
         emit(VerifyOtpSuccessState());

       }else{
         emit(VerifyOtpErrorState(message: otpResponse.message));
       }
    } catch (e) {
      emit(VerifyOtpErrorState(message: "something wrong happened"));
    }
  }
}
