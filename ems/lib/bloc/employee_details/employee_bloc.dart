import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'employee_event.dart';
import 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  EmployeeBloc() : super(EmployeeInitial()) {
    on<FetchEmployee>((event, emit) async {
      emit(EmployeeLoading());
      try {
        final uri = Uri.parse("http://10.0.2.2:8080/api/ems/${event.id}");
        final response = await http.get(uri);

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          emit(EmployeeLoaded(data));
        } else {
          emit(EmployeeError('Failed: ${response.statusCode}'));
        }
      } catch (e) {
        emit(EmployeeError('Error: $e'));
      }
    });

    on<UpdateEmployeeDetails>((event, emit) {
      if (state is EmployeeLoaded) {
        emit(EmployeeLoaded(event.updatedData));
        }
    });

    on<ClearEmployeeData>((event, emit) {
      emit(EmployeeInitial());
    });
  }
}
