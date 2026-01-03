import 'package:ems/bloc/add_employee/add_employee_bloc.dart';
import 'package:ems/bloc/employee_details/employee_bloc.dart';
import 'package:ems/bloc/employee_search/employee_search_bloc.dart';
import 'package:ems/router/app_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/add_task/add_task_bloc.dart';

void main() {
  // runApp(const MyApp());
  runApp(
      MultiBlocProvider(
          providers: [
            BlocProvider(create: (context)=>EmployeeBloc()),
            BlocProvider(create: (context) => EmployeeSearchBloc()),
            BlocProvider(create: (context) => AddEmployeeBloc()),
            BlocProvider(create: (context) => AddTaskBloc()),
          ],
          child: const MyApp()
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}