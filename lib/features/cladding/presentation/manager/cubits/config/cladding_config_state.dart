part of 'cladding_config_cubit.dart';

@immutable
abstract class CladdingConfigState {}

class CladdingConfigInitial extends CladdingConfigState {}

class CladdingConfigSuccess extends CladdingConfigState {
  final ConfigCladdingEntity claddingEntity;

  CladdingConfigSuccess({required this.claddingEntity});
}

class CladdingConfigFailed extends CladdingConfigState {
  final String message;

  CladdingConfigFailed({required this.message});
}

class CladdingConfigLoading extends CladdingConfigState {}
