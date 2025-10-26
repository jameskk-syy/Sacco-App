import 'dart:async';

// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:login_sinup_ui/data/repositories/loan_repo.dart';
import 'package:login_sinup_ui/data/responses/check_limit_response.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';


part 'check_limit_event.dart';
part 'check_limit_state.dart';

class CheckLimitBloc extends Bloc<CheckLimitEvent, CheckLimitState> {
  CheckLimitBloc() : super(CheckLimitInitial()) {
    on<CheckLimitRequestEvent>(checkLimitRequestEvent);
  }

  Future<void> checkLimitRequestEvent(CheckLimitRequestEvent event, Emitter<CheckLimitState> emit) async {
    emit(CheckLimitLoadingState());
    try {
       CheckLimitResponse checkLimitResponse =  await LoanRepository.checkLoanLimit(event.phoneNumber);
       if(checkLimitResponse.statusCode == "S0"){
        emit(CheckLimitLoadedState(checkLimitResponse: checkLimitResponse));
       }
       else{
        emit(CheckLimitErrorState(message: checkLimitResponse.message));
       }
    } catch (e) {
      emit(CheckLimitErrorState(message: "Something wrong happend"));
    }
  }
}
