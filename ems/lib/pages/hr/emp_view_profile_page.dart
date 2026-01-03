import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;

class EmpViewProfilePage extends StatefulWidget {
  final int empId;
  const EmpViewProfilePage({super.key, required this.empId});

  @override
  State<EmpViewProfilePage> createState() => _EmpViewProfilePageState();
}

class _EmpViewProfilePageState extends State<EmpViewProfilePage> {
  Map<String, dynamic>? data;
  bool _isLoading = true;
  bool _isEditing = false;

  late TextEditingController _nameController;
  late TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    fetchData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> fetchData() async {
    try {
      final url = Uri.parse(
          'http://10.0.2.2:8080/api/ems/${widget.empId}/tasks');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        setState(() {
          data = decoded;
          _nameController.text = data?['name'] ?? '';
          _phoneController.text = data?['phone'] ?? '';
          _isLoading = false;
        });
      } else {
        _showSnack('Failed to load profile');
      }
    } catch (e) {
      _showSnack('Error: $e');
    }
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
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

  /// ✅ UPDATE PROFILE (FIXED)
  Future<void> _updateProfile() async {
    final url =
        'http://10.0.2.2:8080/api/ems/${widget.empId}';

    try {
      final response = await http.put(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': _nameController.text,
          'phone': _phoneController.text,
        }),
      );

      if (response.statusCode == 200) {
        setState(() {
          data!['name'] = _nameController.text;
          data!['phone'] = _phoneController.text;
          _isEditing = false;
        });

        _showSnack('Profile updated successfully');
      } else {
        _showSnack(
            'Failed to update profile: ${response.statusCode}');
      }
    } catch (e) {
      _showSnack('An error occurred: $e');
    }
  }

  /// 🔹 Remove employee
  Future<void> _removeEmployee() async {
    final url = Uri.parse('http://10.0.2.2:8080/api/ems/${widget.empId}');

    try {
      final response = await http.delete(url);

      if (response.statusCode == 200) {
        _showSnack('Employee removed successfully');

        // Go back and notify previous page
        if (mounted) context.pop();
      } else if (response.statusCode == 404) {
        _showSnack('Employee not found');
      } else {
        _showSnack('Failed to remove employee');
      }
    } catch (e) {
      _showSnack('Error: $e');
    }
  }

  /// 🔹 Show confirmation dialog for removing employee
  Future<void> _showDeleteConfirmationDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // User must tap button
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Deletion'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Are you sure you want to delete this employee?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('No'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Yes'),
              onPressed: () {
                context.pop();
                _removeEmployee();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading || data == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    /// ✅ SAFE TASK PARSING
    final List<Map<String, dynamic>> tasks =
    List<Map<String, dynamic>>.from(data?['tasks'] ?? []);
    //final tasks = (data?['tasks'] as List? ?? [])
    //     .cast<Map<String, dynamic>>();

    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Scaffold(
        appBar: AppBar(title: Text(data?['name'] ?? 'Profile')),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            await context.push('/add_task/${widget.empId}');
            fetchData();
          },
          icon: const Icon(Icons.add),
          label: const Text('Add Task'),
        ),
        body: RefreshIndicator(
          onRefresh: fetchData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 20),

                CircleAvatar(
                  radius: 50,
                  child: Text(
                    (data?['name'] ?? 'U')[0].toUpperCase(),
                    style: const TextStyle(fontSize: 40),
                  ),
                ),

                const SizedBox(height: 20),

                _isEditing
                    ? TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(labelText: 'Name'),
                      )
                    : _infoTile(Icons.person, 'Name', data?['name']),

                _infoTile(Icons.email, 'Email', data?['email']),

                _isEditing
                    ? TextFormField(
                        controller: _phoneController,
                        decoration: const InputDecoration(labelText: 'Phone'),
                      )
                    : _infoTile(Icons.phone, 'Phone', data?['phone']),

                const SizedBox(height: 20),

                /// ✅ ACTION BUTTONS (FIXED)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _isEditing
                          ? _updateProfile
                          : () => setState(() => _isEditing = true),
                      icon: Icon(
                        _isEditing ? Icons.save : Icons.edit,
                        color: Colors.blueAccent,
                      ),
                      label:
                          Text(_isEditing ? 'Save Profile' : 'Edit Profile'),
                    ),
                    ElevatedButton.icon(
                      onPressed: _showDeleteConfirmationDialog,
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      label: const Text('Remove Employee'),
                    ),
                  ],
                ),

                const SizedBox(height: 25),
                const Divider(thickness: 2),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Tasks',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 10),

                if (tasks.isEmpty)
                  const Text('No tasks assigned.')
                else
                  Column(
                    children: tasks.map((task) {
                      return Card(
                        child: ListTile(
                          leading:
                              Icon(Icons.task, color: _getColor(task['status'])),
                          title: Text(task['title'] ?? ''),
                          subtitle: Text(task['description'] ?? ''),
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
                      );
                    }).toList(),
                  ),

                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoTile(
      IconData icon, String title, String? value) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(value ?? ''),
      ),
    );
  }
}
