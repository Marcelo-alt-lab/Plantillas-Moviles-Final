import 'package:flutter_bloc/flutter_bloc.dart';
import '../api/Service.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(UserInitial()) {
    on<BuscarUserEvent>((event, emit) async {
      emit(UserLoading());
      try {
        final user = await Service.queryUser(event.id);
        emit(UserLoaded(user));
      } catch (e) {
        emit(UserError(e.toString()));
      }
    });
  }
}
