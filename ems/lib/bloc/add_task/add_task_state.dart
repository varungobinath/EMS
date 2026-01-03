part of 'add_task_bloc.dart';

abstract class AddTaskState {
  const AddTaskState();
}

class AddTaskInitial extends AddTaskState {}

class AddTaskLoading extends AddTaskState {}

class AddTaskSuccess extends AddTaskState{}

class AddTaskFailure extends AddTaskState {
  final String error;

  const AddTaskFailure(this.error);
}