part of 'add_task_bloc.dart';

abstract class AddTaskEvent {
  const AddTaskEvent();
}

class AddTaskButtonPressed extends AddTaskEvent {
  final int employeeId;
  final String title;
  final String description;

  const AddTaskButtonPressed({
    required this.employeeId,
    required this.title,
    required this.description,
  });
}

class ClearAddTaskData extends AddTaskEvent {}
