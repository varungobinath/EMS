part of 'employee_search_bloc.dart';

@immutable
abstract class EmployeeSearchEvent {}

class SearchQueryChanged extends EmployeeSearchEvent {
  final String query;

  SearchQueryChanged(this.query);
}

class ClearEmployeeSearchData extends EmployeeSearchEvent {}
