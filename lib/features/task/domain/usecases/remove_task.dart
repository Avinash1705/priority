import '../repositories/task_repository/TaskRepository.dart';

class RemoveTask {
  final TaskRepository repository;

  RemoveTask(this.repository);

  Future<void> call(int id) async {
    if (id <= 0) throw Exception("Invalid ID");
    await repository.removeTask(id as String);
  }
}
