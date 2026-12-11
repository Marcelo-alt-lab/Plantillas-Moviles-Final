abstract class UserEvent {}

class BuscarUserEvent extends UserEvent {
  final String id;
  BuscarUserEvent(this.id);
}
