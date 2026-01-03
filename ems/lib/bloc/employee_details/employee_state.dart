abstract class EmployeeState {}

class EmployeeInitial extends EmployeeState {}

class EmployeeLoading extends EmployeeState {}

class EmployeeLoaded extends EmployeeState {
  final Map<String, dynamic> data;
  EmployeeLoaded(this.data);
}

class EmployeeError extends EmployeeState {
  final String message;
  EmployeeError(this.message);
}
