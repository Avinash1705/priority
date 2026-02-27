//emit = send new state to ui from bloc

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:priority/features/task/domain/entities/task.dart';

import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/remove_task.dart';
import '../../domain/usecases/reorder_task.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasks getTasks;
  final AddTask addTask;
  final RemoveTask removeTask;
  final ReorderTask reorderTask;


  TaskBloc({
    required this.getTasks,
    required this.addTask,
    required this.removeTask,
    required this.reorderTask,

  }) : super(TaskState()) {
    on<LoadTasks>(_onLoad);
    on<AddTaskEvent>(_addTaskEvent);
    on<RemoveTaskEvent>(_removeTaskEvent);
    on<ReorderTaskEvent>(_reorderTaskEvent);
  }

  Future<void> _onLoad(LoadTasks event, Emitter<TaskState> emit) async {
    emit(state.copyWith(status: TaskStatus.loading));
    try {
      final tasks = await getTasks();
      emit(state.copyWith(tasks: tasks, status: TaskStatus.success));
    }
    catch (ex) {
      emit(state.copyWith(status: TaskStatus.failure, error: ex.toString()));
    }
  }

  Future<void> _addTaskEvent(AddTaskEvent event, Emitter<TaskState> emit) async {
    try {
      final task = Task(id: DateTime.now().toString(),
          title: event.title,
          description: event.description,
          createdAt: DateTime.now(), position: 0);
      await addTask(task);
      add(LoadTasks());
    }
    catch (e) {
      emit(state.copyWith(status: TaskStatus.failure,error: e.toString()));
    }
  }

  FutureOr<void> _removeTaskEvent(RemoveTaskEvent event, Emitter<TaskState> emit,) async{
    await removeTask(event.id as int);
    add(LoadTasks());
  }



  FutureOr<void> _reorderTaskEvent(ReorderTaskEvent event, Emitter<TaskState> emit) async{
    await reorderTask(event.oldIndex,event.newIndex);
    add(LoadTasks());
  }
}
