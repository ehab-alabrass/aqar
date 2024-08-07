import 'package:aqar/features/profile/domain/usecases/register_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../core/params/user_param.dart';

part 'add_user_state.dart';

class AddUserCubit extends Cubit<AddUserState> {
  final RegisterUseCase registerUseCase;
  UserParam userParam = UserParam.newUser();

  AddUserCubit({required this.registerUseCase}) : super(AddUserInitial());
}
