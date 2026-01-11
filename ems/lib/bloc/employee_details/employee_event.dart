abstract class EmployeeEvent {}

class FetchEmployee extends EmployeeEvent {
  final int id;
  FetchEmployee(this.id);
}

class UpdateEmployeeDetails extends EmployeeEvent {
  final Map<String, dynamic> updatedData;
  UpdateEmployeeDetails(this.updatedData);
}

class ClearEmployeeData extends EmployeeEvent {}
