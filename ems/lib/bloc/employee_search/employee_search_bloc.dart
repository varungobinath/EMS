import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

part 'employee_search_event.dart';
part 'employee_search_state.dart';

class EmployeeSearchBloc extends Bloc<EmployeeSearchEvent, EmployeeSearchState> {
  EmployeeSearchBloc() : super(EmployeeSearchInitial()) {
    on<SearchQueryChanged>(_onSearchQueryChanged);

    on<ClearEmployeeSearchData>((event, emit) {
      emit(EmployeeSearchInitial());
    });
  }

  Future<void> _onSearchQueryChanged(
    SearchQueryChanged event,
    Emitter<EmployeeSearchState> emit,
  ) async {
    emit(EmployeeSearchLoading());
    try {
      final uri = Uri.parse('http://10.0.2.2:8080/api/ems/?keyword=${event.query}');
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final employees = jsonDecode(response.body) as List;
        emit(EmployeeSearchLoaded(employees));
      } else {
        emit(EmployeeSearchError('Failed to load employees'));
      }
    } catch (e) {
      emit(EmployeeSearchError('An error occurred: $e'));
      print(e.toString());
    }
  }
}
