
import 'package:priority/features/task/domain/entities/task.dart';
import 'package:priority/features/task/domain/repositories/task_repository/TaskRepository.dart';

class GetTasks {
  final TaskRepository repository;
  GetTasks(this.repository);

  Future<List<Task>> call() async{
    return await repository.getTask();
  }
}