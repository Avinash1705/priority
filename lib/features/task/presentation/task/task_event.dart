abstract class TaskEvent {}


class InitEvent extends TaskEvent {}

class LoadTasks extends TaskEvent {}
class AddTaskEvent extends TaskEvent {
  final String title;
  final String description;

  AddTaskEvent(this.title, this.description);
}
class RemoveTaskEvent  extends TaskEvent {
  String id ;
  RemoveTaskEvent(this.id);
}
class ReorderTaskEvent  extends TaskEvent {
  final int oldIndex;
  final int newIndex;
  ReorderTaskEvent(this.oldIndex, this.newIndex);
}