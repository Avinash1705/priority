
import '../../domain/entities/task.dart';

enum TaskStatus { initial,loading,success,failure}


class TaskState {
  final List<Task> tasks;
  final TaskStatus status;
  final String? error;

  //for initial values
  const TaskState({
    this.tasks = const [],
    this.status = TaskStatus.initial,
    this.error,
  });

  //while calling function use this
  // reason = bloc emit new state not work with old objects

  TaskState copyWith({
    List<Task>? tasks,
    TaskStatus? status,
    String? error,
  }) {
    return TaskState(
      tasks: tasks ?? this.tasks,
      status: status ?? this.status,
      error: error,
    );
  }

  @override
  List<Object?> get props => [tasks, status, error];
}


