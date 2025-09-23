import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/features/profile/domain/usecases/change_password_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:meta/meta.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final ChangePasswordUseCase changePasswordUseCase;
  late UserParam param;

  ResetPasswordCubit({required this.changePasswordUseCase})
      : super(ResetPasswordInitial());


  Future<void> sendResetPasswordOrder() {
    return Future.value(unit);
  }
}
