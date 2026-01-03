import 'package:ems/pages/hr/add_emp.dart';
import 'package:ems/pages/profile_page.dart';
import 'package:go_router/go_router.dart';

import '../pages/hr/add_task.dart';
import '../pages/hr/emp_view_profile_page.dart';
import '../pages/main_page.dart';
import '../pages/login.dart';
import '../pages/password_page.dart';

final GoRouter appRouter = GoRouter(routes: [
  GoRoute(
    path: '/',
    builder: (context, state) => const Login(),
  ),
  GoRoute(
    path: '/ems/:emailId',
    builder: (context, state) {
      final emailId = int.parse(state.pathParameters['emailId']!);
      return MainPage(
        employeeId: emailId,
      );
    },
  ),
  GoRoute(
      path: '/profile',
      builder: (context, state) {
        return const ProfilePage();
      }),
  GoRoute(
    path: '/change-password',
    builder: (context, state) => const PasswordPage(),
  ),
  GoRoute(
    path: '/add_emp',
    builder: (context, state) => const AddEmployeePage(),
  ),
  GoRoute(
    path: '/add_task/:empId',
    builder: (context, state){
      final empId = int.parse(state.pathParameters['empId']!);
      return AddTaskPage(empId: empId);
    }
  ),
  GoRoute(
    path: '/profile/:empId',
    builder: (context, state){
      final empId = int.parse(state.pathParameters['empId']!);
      return EmpViewProfilePage(empId: empId);
    }
  )
]);