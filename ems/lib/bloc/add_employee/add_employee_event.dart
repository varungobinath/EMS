part of 'add_employee_bloc.dart';

abstract class AddEmployeeEvent {
  const AddEmployeeEvent();
}

class AddEmployeeButtonPressed extends AddEmployeeEvent {
  final String name;
  final String email;
  final String password;
  final String phone;

  const AddEmployeeButtonPressed({
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
  });
}

class ClearAddEmployeeData extends AddEmployeeEvent {}