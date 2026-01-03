import 'package:ems/pages/employee/emp_main_page.dart';
import 'package:ems/pages/hr/hr_main_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ems/bloc/employee_details/employee_bloc.dart';
import 'package:ems/bloc/employee_details/employee_event.dart';
import 'package:ems/bloc/employee_details/employee_state.dart';

class MainPage extends StatefulWidget {
  final int employeeId;
  const MainPage({super.key, required this.employeeId});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  void initState() {
    super.initState();
    context.read<EmployeeBloc>().add(FetchEmployee(widget.employeeId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmployeeBloc, EmployeeState>(
      builder: (context, state) {
        if (state is EmployeeLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (state is EmployeeLoaded) {
          final role = state.data['role'];
          if (role == 'HR') {
            return const HrMainPage();
          } else {
            return const EmpMainPage();
          }
        } else if (state is EmployeeError) {
          return Scaffold(
            body: Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          );
        } else {
          return const Scaffold(
            body: Center(child: Text('No data loaded.')),
          );
        }
      },
    );
  }
}
