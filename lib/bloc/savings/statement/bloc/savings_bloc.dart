import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:login_sinup_ui/data/repositories/transaction_repo.dart';
import 'package:login_sinup_ui/data/responses/fullstatement.dart';
import 'package:login_sinup_ui/data/responses/saving_min_response.dart';
import 'package:meta/meta.dart';

part 'savings_event.dart';
part 'savings_state.dart';

class SavingsBloc extends Bloc<SavingsEvent, SavingsState> {
  SavingsBloc() : super(SavingsInitial()) {
    on<SavingsInitialEvent>(savingsInitialEvent);
    on<SavingFullStatementEvent>(savingFullStatementEvent);
  }

  Future<void> savingsInitialEvent(
    SavingsInitialEvent event,
    Emitter<SavingsState> emit,
  ) async {
    emit(SavingsLoadingState());
    try {
      final MiniStatementResponse miniStatementEntry = await TransactionRepository.getSavingsMiniStatement(phoneNumber: event.phoneNumber);
      if(miniStatementEntry.statusCode == "S0"){
      emit(SavingsLoadedState(entries: miniStatementEntry.entries));
      }
      else{
        emit(SavingsErrorStates(message: "no  data found"));
      }
    } catch (e) {
       emit(SavingsErrorStates(message: "An error  ocurred"));
    }
  }

  Future<void> savingFullStatementEvent(SavingFullStatementEvent event, Emitter<SavingsState> emit) async {
     emit(SavingsLoadingState());
    try {
      final FullSavingStatementResponse miniStatementEntry = await TransactionRepository.getFullStatement(phoneNumber: event.phoneNumber);
      if(miniStatementEntry.statusCode == "S0"){
      emit(SavingsLoadedsState(message: "Full statement sent,  please check  your email"));
      }
      else{
        emit(SavingsErrorStatesFull(message: "no  data found"));
      }
    } catch (e) {
       emit(SavingsErrorStatesFull(message: "An error  ocurred"));
    }
  }
}
