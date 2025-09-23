part of 'governorate_cubit.dart';

@immutable
abstract class GovernorateState {}

class GovernorateInitial extends GovernorateState {}

class GovernorateSuccess extends GovernorateState {
  final GovernorateEntity governorates;

  GovernorateSuccess({required this.governorates});
}

class GovernorateFailed extends GovernorateState {
  final String message;

  GovernorateFailed({required this.message});
}

class GovernorateLoading extends GovernorateState {}
