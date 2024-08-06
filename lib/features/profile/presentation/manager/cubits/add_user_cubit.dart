import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../core/params/user_param.dart';

part 'add_user_state.dart';

class AddUserCubit extends Cubit<AddUserState> {
   UserParam userParam = UserParam.newUser();
  AddUserCubit() : super(AddUserInitial());
}
