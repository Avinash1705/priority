/*Async handling

Simulated network delay

Encapsulation*/

import 'dart:convert';

import 'package:priority/core/database/app_database.dart';
import 'package:priority/features/task/domain/entities/task.dart';
import 'package:priority/features/task/domain/repositories/task_repository/TaskRepository.dart';
import 'package:sqflite/sqflite.dart';

import '../../../../core/constants/AppConstant.dart';

class TaskRepositoryImpl implements TaskRepository {
  final dbProvider = AppDatabase.instance;
  // final List<Task> _task = [];
  // final List<Task> _task = [
  //   Task(
  //     id: "1",
  //     title: "Learn Clean Architecture",
  //     description: "Understand layers and separation",
  //     createdAt: DateTime.now(),
  //   ),
  //   Task(
  //     id: "2",
  //     title: "Practice BLoC",
  //     description: "Build task feature properly",
  //     createdAt: DateTime.now(),
  //   ),
  //   Task(
  //     id: "3",
  //     title: "Prepare for Interview",
  //     description: "Revise SOLID principles",
  //     createdAt: DateTime.now(),
  //   ),
  //   for(int i=4;i<10;i++)  Task(
  //     id: "$i",
  //     title: "$i Prepare for Interview",
  //     description: "Revise SOLID principles",
  //     createdAt: DateTime.now(),
  //   ),
  // ];
  // @override
  // Future<void> addTask(Task task) async {
    // await Future.delayed(Duration(milliseconds: 300));
    // return _task.add(task);
    @override
    Future<void> addTask(Task task) async {
      final db = await dbProvider.database;

      final count = Sqflite.firstIntValue(
          await db.rawQuery('SELECT COUNT(*) FROM tasks')
      );

      await db.insert('tasks', {
        'id': task.id,
        'title': task.title,
        'description': task.description,
        'createdAt': task.createdAt.toIso8601String(),
        'position': count ?? 0,
      });
    }


  @override
  Future<List<Task>> getTask() async{
    // await Future.delayed(Duration(seconds: 3));
    // return _task;
    final db = await dbProvider.database;
    final result = await db.query(taskTableName,orderBy: 'position ASC');
    return result.map((json) => Task(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      position: json['position'] as int,
    )).toList();
  }

  @override
  Future<void> removeTask(String id) async{
      // _task.removeWhere((item) => item.id == id);
    final db = await dbProvider.database;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> reorderTask(int oldIndex, int newIndex) async {
    final db = await dbProvider.database;

    final tasks = await getTask();

    if (newIndex > oldIndex) newIndex -= 1;

    final item = tasks.removeAt(oldIndex);
    tasks.insert(newIndex, item);

    // 🔥 Transaction for safety
    await db.transaction((txn) async {
      for (int i = 0; i < tasks.length; i++) {
        await txn.update(
          'tasks',
          {'position': i},
          where: 'id = ?',
          whereArgs: [tasks[i].id],
        );
      }
    });
  }
}