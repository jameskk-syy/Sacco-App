part of 'product_bloc.dart';

@immutable
sealed class ProductState {}

final class ProductInitial extends ProductState {}
final class ProductActionState extends ProductState{}
final  class ProductLoadingState extends ProductState{}
final  class ProductErrorState extends ProductActionState{
  final String errorMessage;
  ProductErrorState(this.errorMessage);
}
final class ProductSuccessState extends ProductState{
  final ProductsListResponse productsListResponse;
  final CheckLimitResponse checkLimitResponse;
  ProductSuccessState(this.productsListResponse, this.checkLimitResponse);
}

final class MyLoanProductsSuccess  extends ProductState {
  final  AccountBalanceResponse accountBalanceResponse;
  final LoanAccountListResponse loanAccountResponse;

  MyLoanProductsSuccess({required this.accountBalanceResponse,  required this.loanAccountResponse});
}

