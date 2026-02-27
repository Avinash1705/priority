import 'package:priority/features/task/domain/entities/task.dart';

import '../repositories/task_repository/TaskRepository.dart';

class AddTask {
  final TaskRepository repository;
  AddTask(this.repository);

  Future<void> call(Task task) async{
    if(task.title.isEmpty){
      throw Exception("Title Can't be empty");
    }
    await repository.addTask(task);
  }
}