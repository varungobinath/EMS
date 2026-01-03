import 'dart:convert';

import 'package:ems/bloc/employee_details/employee_bloc.dart';
import 'package:ems/widgets/custom_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../../bloc/employee_details/employee_state.dart';

class EmpMainPage extends StatefulWidget {
  const EmpMainPage({super.key});

  @override
  State<EmpMainPage> createState() => _EmpMainPageState();
}

class _EmpMainPageState extends State<EmpMainPage> {
  List<Map<String, dynamic>> tasks = [];
  int _selectedTask = -1;


  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> fetchData() async {
    final state = context.read<EmployeeBloc>().state;

    if (state is EmployeeLoaded) {
      final empId = state.data['id'];

      try {
        final uri =
        Uri.parse('http://10.0.2.2:8080/api/ems/task/$empId');
        final response = await http.get(uri).timeout(const Duration(seconds: 5));

        if (response.statusCode == 200) {
          final List<dynamic> data = jsonDecode(response.body);

          setState(() {
            tasks = data.cast<Map<String, dynamic>>();
          });
        } else {
          _showSnackBar('Failed to load tasks: ${response.statusCode}');
        }
      } on http.ClientException catch (e) {
        _showSnackBar('Error fetching tasks: $e');
      } catch (e) {
        _showSnackBar('Error fetching tasks: $e');
      }
    } else {
      _showSnackBar('Employee not loaded yet');
    }
  }



  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Color _getColor(String status) {
    switch (status) {
      case 'NOT_STARTED':
        return Colors.orange;
      case 'PENDING':
        return Colors.blue;
      case 'COMPLETED':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Future<void> _updateTaskStatus(int taskId, String status) async {
    try {
      final uri =
      Uri.parse('http://10.0.2.2:8080/api/ems/task/$taskId?status=$status');
      final response = await http.patch(uri);

      if (response.statusCode == 200) {
        fetchData();
      } else {
        _showSnackBar('Failed to update task status: ${response.statusCode}');
      }
    } catch (e) {
      _showSnackBar('Error updating task status: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee'),
      ),
      drawer: const CustomDrawer(),
      body: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTask = -1;
          });
        },
        child: BlocBuilder<EmployeeBloc, EmployeeState>(
          builder: (context, state) {
            if (state is EmployeeLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is EmployeeLoaded) {
              return RefreshIndicator(
                onRefresh: fetchData,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Tasks',
                            style: TextStyle(
                                fontSize: 22,),
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (tasks.isEmpty)
                          const Text('No tasks assigned.')
                        else
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: tasks.length,
                            itemBuilder: (context, index) {
                              final task = tasks[index];
                              final isExpanded = _selectedTask == index;
                              return Card(
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 0, vertical: 4),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(12),
                                  onTap: () {
                                    setState(() {
                                      _selectedTask = isExpanded ? -1 : index;
                                    });
                                  },
                                  child: Column(
                                    children: [
                                      ListTile(
                                        contentPadding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
                                        leading:
                                        Icon(Icons.task, color: _getColor(task['status'])),
                                        title: Text(task['title'] ?? ''),
                                    subtitle: isExpanded
                                        ? Text(task['description'] ?? '')
                                        : null,
                                        trailing: Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              task['status'] ?? '',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: _getColor(task['status'] ?? ''),
                                              ),
                                            ),
                                            Text(
                                              task['dateAssigned'] ?? '',
                                              style: const TextStyle(
                                                  fontSize: 12, color: Colors.grey),
                                            ),
                                          ],
                                        ),
                                      ),
                                      AnimatedCrossFade(
                                        firstChild:
                                        const SizedBox.shrink(),
                                        secondChild: Padding(
                                          padding:
                                          const EdgeInsets.only(top: 4),
                                          child: Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                            children: [
                                              IconButton(
                                                icon: const Icon(
                                                    Icons.cancel,
                                                    color: Colors.orange,
                                                    size: 30,
                                                ),
                                                onPressed: () =>
                                                    _updateTaskStatus(
                                                        task['id'],
                                                        'NOT_STARTED'),

                                              ),
                                              IconButton(
                                                icon: const Icon(
                                                    Icons.pending,
                                                    color: Colors.blue,
                                                    size: 30,
                                                ),
                                                onPressed: () =>
                                                    _updateTaskStatus(
                                                        task['id'],
                                                        'PENDING'),
                                              ),
                                              IconButton(
                                                icon: const Icon(
                                                    Icons.check_circle,
                                                    color: Colors.green,
                                                    size: 30,
                                                ),
                                                onPressed: () =>
                                                    _updateTaskStatus(
                                                        task['id'],
                                                        'COMPLETED'),
                                              ),
                                            ],
                                          ),
                                        ),
                                        crossFadeState: isExpanded
                                            ? CrossFadeState.showSecond
                                            : CrossFadeState.showFirst,
                                        duration: const Duration(
                                            milliseconds: 250),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              );
            } else {
              return const Center(
                child: Text(
                  'Error!',
                  style: TextStyle(fontSize: 24),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}