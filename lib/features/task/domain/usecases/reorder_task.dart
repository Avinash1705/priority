

import '../repositories/task_repository/TaskRepository.dart';

class ReorderTask {
  final TaskRepository repository;

  ReorderTask(this.repository);

  Future<void> call(int oldIndex, int newIndex) async {
    await repository.reorderTask(oldIndex, newIndex);
  }
}