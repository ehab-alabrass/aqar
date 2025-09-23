import 'package:aqar/features/lujain/data_layer/models/deleteEnableDisable/deleteEnableDisable_model.dart';

abstract class DeleteEnableDisableState {}

class InitialState extends DeleteEnableDisableState {}

class LoadState extends DeleteEnableDisableState {}

class SuccessDeleteState extends DeleteEnableDisableState {
  DeleteEnableDisableModel deleteEnableDisableModel;

  SuccessDeleteState(this.deleteEnableDisableModel);
}

class ErrorDeleteState extends DeleteEnableDisableState {
  String error;

  ErrorDeleteState(this.error);
}

class SuccessEnableState extends DeleteEnableDisableState {
  DeleteEnableDisableModel deleteEnableDisableModel;

  SuccessEnableState(this.deleteEnableDisableModel);
}

class ErrorEnableState extends DeleteEnableDisableState {
  String error;

  ErrorEnableState(this.error);
}

class SuccessDisableState extends DeleteEnableDisableState {
  DeleteEnableDisableModel deleteEnableDisableModel;

  SuccessDisableState(this.deleteEnableDisableModel);
}

class ErrorDisableState extends DeleteEnableDisableState {
  String error;

  ErrorDisableState(this.error);
}

class SuccessEditeState extends DeleteEnableDisableState {
  DeleteEnableDisableModel deleteEnableDisableModel;

  SuccessEditeState(this.deleteEnableDisableModel);
}

class ErrorEditeState extends DeleteEnableDisableState {
  String error;

  ErrorEditeState(this.error);
}
