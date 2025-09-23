part of 'search_on_property_cubit.dart';

@immutable
abstract class SearchOnPropertyState {}

class SearchOnPropertyInitial extends SearchOnPropertyState {}

class SearchOnPropertySuccess extends SearchOnPropertyState {
  final PropertyEntity entity;

  SearchOnPropertySuccess({required this.entity});
}

class SearchOnPropertySuccessEmpty extends SearchOnPropertyState {
  final String message;

  SearchOnPropertySuccessEmpty({required this.message});
}

class SearchOnPropertyFailed extends SearchOnPropertyState {
  final String message;

  SearchOnPropertyFailed({required this.message});
}

class SearchOnPropertyLoading extends SearchOnPropertyState {}
