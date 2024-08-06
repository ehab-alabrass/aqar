import 'package:aqar/core/public_features/address/domain/entities/town_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'town_state.dart';

class TownCubit extends Cubit<TownState> {
  TownCubit() : super(TownInitial());
}
