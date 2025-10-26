part of 'entities_bloc.dart';

@immutable
sealed class EntitiesEvent {}
final  class EntitiesSaccoEvent extends EntitiesEvent{
  final String phoneNumber;

  EntitiesSaccoEvent({required this.phoneNumber});
}
