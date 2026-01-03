part of 'add_employee_bloc.dart';

abstract class AddEmployeeState {
  const AddEmployeeState();
}

class AddEmployeeInitial extends AddEmployeeState {}

class AddEmployeeLoading extends AddEmployeeState {}

class AddEmployeeSuccess extends AddEmployeeState {}

class AddEmployeeFailure extends AddEmployeeState {
  final String error;

  const AddEmployeeFailure(this.error);
}