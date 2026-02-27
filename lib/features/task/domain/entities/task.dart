//is used for bussineess rule (No flutter imports)

import 'package:equatable/equatable.dart';

class Task {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final int position;

  const Task({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this. position,
  });

  @override
  List<Object?> get props => [id, title, description, createdAt];
}
