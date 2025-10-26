import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:login_sinup_ui/data/repositories/loan_repo.dart';
import 'package:login_sinup_ui/data/repositories/transaction_repo.dart';
import 'package:login_sinup_ui/data/responses/account_balance_response.dart';
import 'package:login_sinup_ui/data/responses/check_limit_response.dart';
import 'package:login_sinup_ui/data/responses/loan_laccount_isting_response.dart';
import 'package:login_sinup_ui/data/responses/products_List_Response.dart';
import 'package:meta/meta.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(ProductInitial()) {
    on<ProductEvent>((event, emit) {
    });
    on<ProductInitialEvent>(_productInitialEvent);
    on<ProductLoanEvent>(_productLoanEvent);
  }

  FutureOr<void> _productInitialEvent(ProductInitialEvent event, Emitter<ProductState> emit) async{
     try {
      emit(ProductLoadingState());
      final ProductsListResponse productsListResponse =  await TransactionRepository.getProductsList(event.phoneNumber);
      final CheckLimitResponse checkLimitResponse =  await LoanRepository.checkLoanLimit(event.phoneNumber);
      if (productsListResponse.statusCode != 'S0' || checkLimitResponse.statusCode != 'S0') {
        emit(ProductErrorState('Failed to fetch products list'));
        return;
      }
      emit(ProductSuccessState(productsListResponse,checkLimitResponse));
    } catch (e) {
      emit(ProductErrorState("Something wrong happened"));
    }
  }
  
  FutureOr<void> _productLoanEvent(ProductLoanEvent event, Emitter<ProductState> emit) async{
    emit(ProductLoadingState());
    try {
      final accountBalanceResponse = await TransactionRepository.getAccountBalance(event.phoneNumber);
      final  loanAccountResponse  =  await  LoanRepository.getLoanAccounts(event.phoneNumber);
      if(accountBalanceResponse.bankResponseCode == "S0"){
        emit(MyLoanProductsSuccess(accountBalanceResponse: accountBalanceResponse,loanAccountResponse:loanAccountResponse));
      }
      else{
        emit(ProductErrorState("acccount balance not found"));
      }
    } catch (e) {
       emit(ProductErrorState("something wrong happened"));
    }
  }
  }
