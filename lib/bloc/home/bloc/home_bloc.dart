import 'dart:async';

// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:login_sinup_ui/data/repositories/transaction_repo.dart';
import 'package:login_sinup_ui/data/responses/account_balance_response.dart';
import 'package:login_sinup_ui/data/responses/saving_min_response.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeEvent>((event, emit) {});
    on<HomeInitialEvent>(_homeInitialEvent);
  }

  FutureOr<void> _homeInitialEvent(
    HomeInitialEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingsState());
    try {
      // ignore: unused_local_variable
      final phoneNumber = event.phoneNumber;
      final accountBalanceResponse =
      await TransactionRepository.getAccountBalance(event.phoneNumber);
      final MiniStatementResponse miniStatementEntry = await TransactionRepository.getSavingsMiniStatement(phoneNumber: event.phoneNumber);
      if(accountBalanceResponse.bankResponseCode == "S0"){
        emit(HOmeLoadedSuccessfully(accountBalanceResponse: accountBalanceResponse, miniStatementResponse: miniStatementEntry));
      }
      else{
        emit(HomeErrorState("acccount balance not found"));
      }
  
    } catch (e) {
      emit(HomeErrorState("something wrong happened"));
    }
  }
}
