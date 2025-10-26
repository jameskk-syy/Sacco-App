import 'dart:async';

// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:login_sinup_ui/data/repositories/auth_repo.dart';
import 'package:login_sinup_ui/data/responses/entities.dart';
// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';

part 'entities_event.dart';
part 'entities_state.dart';

class EntitiesBloc extends Bloc<EntitiesEvent, EntitiesState> {
  EntitiesBloc() : super(EntitiesInitial()) {
    on<EntitiesEvent>((event, emit) {
      
    });
    on<EntitiesSaccoEvent>(_entitiesSaccoEvent);
  }

  FutureOr<void> _entitiesSaccoEvent(EntitiesSaccoEvent event, Emitter<EntitiesState> emit) async{
     emit(EntitiesLoadingState());
     try {
       final EntitiesResponse entitiesResponse =  await LoginRepository.getUserEntity(event.phoneNumber);
       if(entitiesResponse.statusCode == 302){
        emit(EntitiesLoadesState(entitiesResponse: entitiesResponse));
       }
       else{
        emit(EntitiesErrorState(message: entitiesResponse.message ?? ''));
       }
     } catch (e) {
        emit(EntitiesErrorState(message: "something wrong happened"));
     }
  }
}
