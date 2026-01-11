import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;

part 'add_task_event.dart';
part 'add_task_state.dart';

class AddTaskBloc extends Bloc<AddTaskEvent, AddTaskState> {
  AddTaskBloc() : super(AddTaskInitial()) {
    on<AddTaskButtonPressed>((event, emit) async {
      emit(AddTaskLoading());
      try {
        final response = await http.post(
          Uri.parse('http://10.0.2.2:8080/api/ems/task/${event.employeeId}'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'title': event.title,
            'description': event.description,
          }),
        );

        if (response.statusCode == 201) {
          emit(AddTaskSuccess());
        } else {
          emit(AddTaskFailure(
              'Failed to add task: ${response.statusCode} - ${response.body}'));
        }
      } catch (e) {
        emit(AddTaskFailure(e.toString()));
      }
    });

    on<ClearAddTaskData>((event, emit) {
      emit(AddTaskInitial());
    });
  }
}
