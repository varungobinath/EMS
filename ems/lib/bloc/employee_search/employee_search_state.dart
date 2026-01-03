part of 'employee_search_bloc.dart';

@immutable
abstract class EmployeeSearchState {}

class EmployeeSearchInitial extends EmployeeSearchState {}

class EmployeeSearchLoading extends EmployeeSearchState {}

class EmployeeSearchLoaded extends EmployeeSearchState {
  final List<dynamic> employees;

  EmployeeSearchLoaded(this.employees);
}

class EmployeeSearchError extends EmployeeSearchState {
  final String message;

  EmployeeSearchError(this.message);
}
