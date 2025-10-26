part of 'savings_bloc.dart';

@immutable
sealed class SavingsEvent {}
final  class SavingsInitialEvent extends SavingsEvent{
  final  String  phoneNumber;

  SavingsInitialEvent({required this.phoneNumber});
}
final  class  SavingFullStatementEvent extends SavingsEvent{
  final String phoneNumber;

  SavingFullStatementEvent({required this.phoneNumber});
}
