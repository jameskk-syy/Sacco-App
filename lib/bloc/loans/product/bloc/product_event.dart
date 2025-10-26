part of 'product_bloc.dart';

@immutable
sealed class ProductEvent {}
final  class ProductInitialEvent extends ProductEvent {
  final String phoneNumber;

  ProductInitialEvent({required this.phoneNumber});
}

final  class ProductLoanEvent extends ProductEvent{
  final String phoneNumber;
  ProductLoanEvent({required this.phoneNumber});
}
