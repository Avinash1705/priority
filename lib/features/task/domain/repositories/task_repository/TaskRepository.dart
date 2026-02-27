/*
UI doesn’t know implementation.
Depends on abstraction.
*/
import '../../entities/task.dart';

abstract class TaskRepository {

  Future<List<Task>> getTask();
  Future<void> addTask(Task task);
  Future<void> removeTask(String id);
  Future<void> reorderTask(int oldIndex,int newIndex);
}