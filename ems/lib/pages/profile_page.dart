import 'dart:convert';
import 'package:ems/bloc/employee_details/employee_bloc.dart';
import 'package:ems/bloc/employee_details/employee_event.dart';
import 'package:ems/bloc/employee_details/employee_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EmployeeBloc, EmployeeState>(
      builder: (context, state) {
        if (state is EmployeeLoaded) {
          return _HrProfilePageContent(data: state.data);
        } else {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
      },
    );
  }
}

class _HrProfilePageContent extends StatefulWidget {
  final Map<String, dynamic> data;
  const _HrProfilePageContent({required this.data});

  @override
  State<_HrProfilePageContent> createState() => __HrProfilePageContentState();
}

class __HrProfilePageContentState extends State<_HrProfilePageContent> {
  bool _isEditing = false;
  late TextEditingController _nameController;
  late TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.data['name']);
    _phoneController = TextEditingController(text: widget.data['phone']);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _updateProfile() async {
    final url = 'http://10.0.2.2:8080/api/ems/${widget.data['id']}';
    try {
      final response = await http.put(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'name': _nameController.text,
          'phone': _phoneController.text,
        }),
      );

      if (response.statusCode == 200) {
        // Create a new map with updated data
        final updatedData = Map<String, dynamic>.from(widget.data);
        updatedData['name'] = _nameController.text;
        updatedData['phone'] = _phoneController.text;

        setState(() {
          _isEditing = false;
        });

        // Dispatch the event to update the BLoC for other screens
        context.read<EmployeeBloc>().add(UpdateEmployeeDetails(updatedData));

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
                  Text('Failed to update profile: ${response.statusCode}')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    String? name = widget.data['name'];
    String initial =
        name != null && name.isNotEmpty ? name[0].toUpperCase() : '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context)
              .unfocus(); // Dismiss keyboard when tapping outside
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                CircleAvatar(
                  radius: 50,
                  child: Text(initial, style: const TextStyle(fontSize: 40)),
                ),
                const SizedBox(height: 20),
                _isEditing
                    ? TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(labelText: 'Name'),
                      )
                    : Card(
                        child: ListTile(
                          leading: const Icon(Icons.person),
                          title: const Text('Name'),
                          subtitle: Text(widget.data['name'] ?? ''),
                        ),
                      ),
                const SizedBox(height: 10),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.email_rounded),
                    title: const Text('Email'),
                    subtitle: Text(widget.data['email'] ?? ''),
                  ),
                ),
                const SizedBox(height: 10),
                _isEditing
                    ? TextFormField(
                        controller: _phoneController,
                        decoration: const InputDecoration(labelText: 'Phone'),
                      )
                    : Card(
                        child: ListTile(
                          leading: const Icon(Icons.phone),
                          title: const Text('Phone'),
                          subtitle: Text(widget.data['phone'] ?? ''),
                        ),
                      ),
                const SizedBox(height: 10),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.work),
                    title: const Text('Role'),
                    subtitle: Text(widget.data['role'] ?? ''),
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        context.push('/change-password');
                      },
                      icon: const Icon(Icons.password_sharp, color: Colors.black),
                      label: const Text('Change Password'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                      ),
                    ),
                    ElevatedButton.icon(
                      icon: !_isEditing ? const Icon(Icons.edit, color: Colors.blueAccent)
                                : const Icon(Icons.save, color: Colors.blueAccent),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                      ),
                      onPressed: () {
                        if (_isEditing) {
                          _updateProfile();
                        } else {
                          setState(() {
                            _isEditing = true;
                          });
                        }
                      },
                      label: Text(_isEditing ? 'Save' : 'Edit Profile'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
