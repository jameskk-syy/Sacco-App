part of 'entities_bloc.dart';

@immutable
sealed class EntitiesState {}

final class EntitiesInitial extends EntitiesState {}
final  class EntitiesActionState  extends EntitiesState{}
final  class EntitiesLoadingState  extends EntitiesActionState{}
final  class EntitiesErrorState  extends EntitiesActionState{
  final String  message;

  EntitiesErrorState({required this.message});
}
final  class EntitiesLoadesState  extends EntitiesState{
  final  EntitiesResponse entitiesResponse;

  EntitiesLoadesState({required this.entitiesResponse});
}




