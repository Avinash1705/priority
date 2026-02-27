import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/task_repository_impl.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/remove_task.dart';
import '../../domain/usecases/reorder_task.dart';
import '../task/task_bloc.dart';
import '../task/task_event.dart';
import '../task/task_state.dart';

class TaskPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final repository = TaskRepositoryImpl();
    final getTasks = GetTasks(repository);
    final addTask = AddTask(repository);
    final removeTask = RemoveTask(repository);
    final reorderingTask = ReorderTask(repository);
    return BlocProvider(
      create: (context) => TaskBloc(
        getTasks: getTasks,
        addTask: addTask,
        removeTask: removeTask,
        reorderTask: reorderingTask,
      )..add(LoadTasks()),
      child: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state.status == TaskStatus.loading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state.status == TaskStatus.failure) {
            return Center(child: Text(state.error ?? "Error"));
          }

          if (state.tasks.isEmpty) {
            return Center(child: Text("No Tasks Yet"));
          }

          return Scaffold(
            appBar: AppBar(title: Text("Tasks")),
            body: ReorderableListView.builder(
              itemCount: state.tasks.length,
              itemBuilder: (context, index) {
                final task = state.tasks[index];

                return Dismissible(
                  key: ValueKey(task.id),
                  direction: DismissDirection.endToStart,
                  confirmDismiss: (_) async {
                    return await showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text("Delete ${task.title}"),
                        content: Text("Are you sure?"),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text("Cancel"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: Text("Yes"),
                          ),
                        ],
                      ),
                    );
                  },
                  onDismissed: (_)=>{
                    context.read<TaskBloc>().add(
                      RemoveTaskEvent(task.id),
                    )
                  },
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    color: Colors.red,
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  child: ListTile(
                    title: Text(task.title),
                    subtitle: Text(task.description),
                    trailing: Icon(Icons.drag_handle),
                  ),
                );
              },
              onReorder: (oldIndex, newIndex) {
                if (newIndex > oldIndex) newIndex -= 1;

                context.read<TaskBloc>().add(
                  ReorderTaskEvent(oldIndex, newIndex),
                );
              },
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => context.read<TaskBloc>().add(
                AddTaskEvent("New Task", "Learning BLoC"),
              ),
              child: Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}
