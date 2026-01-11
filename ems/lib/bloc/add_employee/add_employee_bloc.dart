import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;

part 'add_employee_event.dart';
part 'add_employee_state.dart';

class AddEmployeeBloc extends Bloc<AddEmployeeEvent, AddEmployeeState> {
  AddEmployeeBloc() : super(AddEmployeeInitial()) {
    on<AddEmployeeButtonPressed>((event, emit) async {
      emit(AddEmployeeLoading());
      try {
        final response = await http.post(
          Uri.parse('http://10.0.2.2:8080/api/ems/add'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'name': event.name,
            'email': event.email,
            'password': event.password,
            'phone': event.phone,
            'role': 'EMPLOYEE',
          }),
        );

        if (response.statusCode == 201) {
          emit(AddEmployeeSuccess());
        } else {
          emit(AddEmployeeFailure('Failed to add employee: ${response.body}'));
        }
      } catch (e) {
        emit(AddEmployeeFailure(e.toString()));
      }
    });

    on<ClearAddEmployeeData>((event, emit) {
      emit(AddEmployeeInitial());
    });
  }
}
