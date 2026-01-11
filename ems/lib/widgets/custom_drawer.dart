import 'package:ems/bloc/add_employee/add_employee_bloc.dart';
import 'package:ems/bloc/add_task/add_task_bloc.dart';
import 'package:ems/bloc/employee_details/employee_bloc.dart';
import 'package:ems/bloc/employee_details/employee_event.dart';
import 'package:ems/bloc/employee_details/employee_state.dart';
import 'package:ems/bloc/employee_search/employee_search_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: BlocBuilder<EmployeeBloc, EmployeeState>(
        builder: (context, state) {
          if (state is EmployeeLoaded) {
            final employeeData = state.data;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                UserAccountsDrawerHeader(
                  accountName: Text(
                    employeeData['name'] ?? 'Unknown',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  accountEmail: Text(employeeData['email'] ?? 'No Email'),
                  currentAccountPicture: CircleAvatar(
                    backgroundColor: Colors.blueAccent,
                    child: Text(
                      employeeData['name'] != null
                          ? employeeData['name'][0].toUpperCase()
                          : '?',
                      style: const TextStyle(fontSize: 28, color: Colors.white),
                    ),
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.person_2_rounded),
                  title: const Text('Profile'),
                  onTap: () {
                    Navigator.pop(context); // close drawer
                    context.push('/profile');
                  },
                ),
                const Spacer(),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text(
                    'Logout',
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    context.read<EmployeeBloc>().add(ClearEmployeeData());
                    context.read<AddEmployeeBloc>().add(ClearAddEmployeeData());
                    context.read<AddTaskBloc>().add(ClearAddTaskData());
                    context
                        .read<EmployeeSearchBloc>()
                        .add(ClearEmployeeSearchData());
                    Navigator.pop(context); // close drawer
                    context.pushReplacement('/'); // return to login page
                  },
                ),
              ],
            );
          } else {
            // Show a loading or default state in the drawer
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
