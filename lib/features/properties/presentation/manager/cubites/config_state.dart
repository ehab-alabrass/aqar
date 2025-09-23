part of 'config_cubit.dart';

@immutable
abstract class ConfigState {}

class ConfigInitial extends ConfigState {}

class LoadingConfigState extends ConfigState {}

class SuccessConfigState extends ConfigState {
  final ConfigEntity configEntity;


  SuccessConfigState({required this.configEntity});

}

class FailedConfigState extends ConfigState {}