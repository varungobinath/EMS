import 'package:ems/bloc/employee_search/employee_search_bloc.dart';
import 'package:ems/widgets/custom_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HrMainPage extends StatefulWidget {
  const HrMainPage({super.key});

  @override
  State<HrMainPage> createState() => _HrMainPageState();
}

class _HrMainPageState extends State<HrMainPage> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  int? _expandedIndex;

  @override
  void initState() {
    super.initState();
    context.read<EmployeeSearchBloc>().add(SearchQueryChanged(''));
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,

      appBar: AppBar(
        title: const Text('HR Dashboard'),
      ),

      drawer: const CustomDrawer(),

      // 🔥 KEY FIX: Remove focus when drawer opens/closes
      // onDrawerChanged: (_) {
      //   _searchFocusNode.unfocus();
      // },
      // onEndDrawerChanged: (_) {
      //   _searchFocusNode.unfocus();
      // },

      body: GestureDetector(
        behavior: HitTestBehavior.opaque, //make works on empty space, padding, transparent area
        onTap: () {
          _searchFocusNode.unfocus();
          if (_expandedIndex != null) {
            setState(() => _expandedIndex = null);
          }
        },
        child: Column(
          children: [
            // 🔍 Search bar
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _searchController,
                focusNode: _searchFocusNode,
                autofocus: false,
                onChanged: (value) {
                  context
                      .read<EmployeeSearchBloc>()
                      .add(SearchQueryChanged(value));
                },
                decoration: const InputDecoration(
                  labelText: 'Search Employees',
                  hintText: 'Enter name or email...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            // 📋 Employee list
            Expanded(
              child: BlocBuilder<EmployeeSearchBloc, EmployeeSearchState>(
                builder: (context, state) {
                  if (state is EmployeeSearchLoading) {
                    return const Center(
                        child: CircularProgressIndicator());
                  }

                  if (state is EmployeeSearchLoaded) {
                    if (state.employees.isEmpty) {
                      return const Center(
                          child: Text('No employees found.'));
                    }

                    return RefreshIndicator(
                      onRefresh: () async {
                        context.read<EmployeeSearchBloc>().add(
                          SearchQueryChanged(
                              _searchController.text),
                        );
                      },
                      child: ListView.builder(
                        itemCount: state.employees.length,
                        itemBuilder: (context, index) {
                          final employee = state.employees[index];
                          final isExpanded = _expandedIndex == index;

                          return Card(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () {
                                setState(() {
                                  _expandedIndex =
                                  isExpanded ? null : index;
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(employee['email']),
                                    Text(employee['name']),

                                    AnimatedCrossFade(
                                      firstChild:
                                      const SizedBox.shrink(),
                                      secondChild: Padding(
                                        padding:
                                        const EdgeInsets.only(top: 4),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.end,
                                          children: [
                                            IconButton(
                                              tooltip: "View Profile",
                                              icon: const Icon(
                                                  Icons.person,
                                                  color: Colors.blue),
                                              onPressed: () async {
                                                final result = await context.push(
                                                    '/profile/${employee['id']}');
                                                context.read<EmployeeSearchBloc>().add(
                                                      SearchQueryChanged(
                                                          _searchController.text),
                                                    );
                                              },
                                            ),
                                            IconButton(
                                              tooltip: "Add Task",
                                              icon: const Icon(
                                                  Icons.add_task,
                                                  color: Colors.green),
                                              onPressed: () {
                                                context.push(
                                                    '/add_task/${employee['id']}');
                                              },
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
                            ),
                          );
                        },
                      ),
                    );
                  }

                  if (state is EmployeeSearchError) {
                    return Center(child: Text(state.message));
                  }

                  return const Center(
                    child: Text('Enter a query to search employees'),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/add_emp'),
        tooltip: 'Add Employee',
        child: const Icon(Icons.add),
      ),
    );
  }
}
