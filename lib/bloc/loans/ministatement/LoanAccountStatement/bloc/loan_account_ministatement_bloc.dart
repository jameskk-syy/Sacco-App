import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:login_sinup_ui/data/repositories/loan_repo.dart';
import 'package:login_sinup_ui/data/responses/loan_mini_statement_response.dart';
import 'package:meta/meta.dart';

part 'loan_account_ministatement_event.dart';
part 'loan_account_ministatement_state.dart';

class LoanAccountMinistatementBloc extends Bloc<LoanAccountMinistatementEvent, LoanAccountMinistatementState> {
  LoanAccountMinistatementBloc() : super(LoanAccountMinistatementInitial()) {
    on<LoanAccountMiniststementInitialEvent>(loanAccountMiniststementInitialEvent);
  }

  Future<void> loanAccountMiniststementInitialEvent(LoanAccountMiniststementInitialEvent event, Emitter<LoanAccountMinistatementState> emit) async {
    emit(LoanAccountMinistatementLoading());
    try {
      LoanMiniStatementResponse loanMiniStatementResponse =  await LoanRepository.
      getLoanAccountMiniStatement(event.phoneNumber, event.accountNumber); 

      if(loanMiniStatementResponse.statusCode == "S0"){
       emit(LoanAccountMinstatementLoadedState(loanMiniStatementResponse));
      }
      else{
       emit(LoanAccountMiniStatementErrorState(message: "no loan mini statement  found"));
      }
    } catch (e) {
      emit(LoanAccountMiniStatementErrorState(message: "something wrong happened"));
    }
  }
}
