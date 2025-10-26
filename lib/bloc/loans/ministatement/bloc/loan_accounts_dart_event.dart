part of 'loan_accounts_dart_bloc.dart';

@immutable
sealed class LoanAccountsDartEvent {}
final class LaonAccountsInitialEvent extends LoanAccountsDartEvent{
  final String phoneNumber;

  LaonAccountsInitialEvent({required this.phoneNumber});
}
final  class LoanAccountCheckStatementEvent extends LoanAccountsDartEvent{}

