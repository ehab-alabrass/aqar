import 'package:aqar/core/params/search_param.dart';
import 'package:aqar/features/properties/domian/entities/config_entity.dart';
import 'package:aqar/features/properties/domian/usecases/get_config_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_search_config_state.dart';

class GetSearchConfigCubit extends Cubit<GetSearchConfigState> {
  final GetConfigUseCase getConfigUseCase;

  final List<bool> colorsOwnerShip = [];

  SearchParam param = SearchParam.withDefaults();

  GetSearchConfigCubit({required this.getConfigUseCase})
      : super(GetSearchConfigInitial());

  getConfig() async {
    emit(GetSearchConfigLoading());
    final response = await getConfigUseCase.call();

    response.fold((failure) {
      emit(GetSearchConfigFailed(message: ""));
    }, (success) {
      makeListStatesWithOutInitialValue(
          success.msg.ownershipType, colorsOwnerShip);
      param.publicationId = success.msg.publicationType![0].id;

      emit(GetSearchConfigSuccess(entity: success));
    });
  }

  makeListStates(list, convertedList) {
    convertedList.clear();
    convertedList.add(true);
    for (int i = 1; i < list.length; i++) {
      convertedList.add(false);
    }
  }

  makeListStatesWithOutInitialValue(list, convertedList) {
    convertedList.clear();
    for (int i = 0; i < list.length; i++) {
      convertedList.add(false);
    }
  }

  changeStateColor(index, list) {
    for (int i = 0; i < list.length; i++) {
      list[i] = false;
    }
    list[index] = true;
  }

  changeOneItemColor(index, list) {
    list[index] = !list[index];
  }
}
