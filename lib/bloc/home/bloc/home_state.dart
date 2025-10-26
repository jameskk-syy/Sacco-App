part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class HomeActionState extends HomeState {}

final class HomeLoadingState extends HomeState {}
final class HomeLoadingsState extends HomeActionState {}

final class HOmeLoadedSuccessfully extends HomeState {
  final AccountBalanceResponse accountBalanceResponse;
  final MiniStatementResponse  miniStatementResponse;

  HOmeLoadedSuccessfully({required this.accountBalanceResponse, required this.miniStatementResponse});
}

final class HomeErrorState extends HomeActionState {
  final String errorMessage;
  HomeErrorState(this.errorMessage);
}
