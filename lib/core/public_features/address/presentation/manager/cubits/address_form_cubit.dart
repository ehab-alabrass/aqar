import 'dart:developer';

import 'package:aqar/core/public_features/address/domain/entities/governorate_entity.dart';
import 'package:aqar/core/public_features/address/domain/entities/region_entity.dart';
import 'package:aqar/core/public_features/address/domain/entities/town_entity.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_governorate_use_case.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_regions_use_case.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_towns_use_case.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_state.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

class AddressFormCubit extends Cubit<AddressFormState> {
  AddressFormCubit(
      this.getGovernoratesUseCase, this.getRegionsUseCase, this.getTownsUseCase)
      : super(AddressFormState.initial()) {
    getGovernorate();
  }

  final GetGovernorateUseCase getGovernoratesUseCase;
  final GetRegionsUseCase getRegionsUseCase;
  final GetTownsUseCase getTownsUseCase;

  Future<void> getGovernorate() async {
    emit(
      state.copyWith(
        governorateState: state.governorateState.copyWith(isLoading: true),
        townsState: state.townsState.copyWith(
          towns: [],
        ),
        regionsState: state.regionsState.copyWith(
          regions: [],
        ),
      ),
    );
    final response = await getGovernoratesUseCase.call();
    response.fold(
      (_) {},
      (success) async {
        emit(
          state.copyWith(
            governorateState: state.governorateState.copyWith(
              governorates: success.governorates,
              selectedGovernorate: success.governorates.first,
              isLoading: false,
            ),
          ),
        );
        getRegions(success.governorates.first.id);
      },
    );
  }

  Future<void> getRegions(int govId) async {
    emit(state.copyWith(
      regionsState: state.regionsState.copyWith(
        isLoading: true,
      ),
      townsState: state.townsState.copyWith(
        towns: [],
      ),
    ));
    final response = await getRegionsUseCase.call(govId);

    response.fold(
      (_) {},
      (success) async {
        print(success.regions);
        if (success.regions.isNotEmpty) {
          emit(
            state.copyWith(
              regionsState: state.regionsState.copyWith(
                regions: success.regions,
                selectedRegion: success.regions.first,
                isLoading: false,
              ),
            ),
          );
          getTowns(success.regions.first.id);
        }
      },
    );
  }

  Future<void> getTowns(int regId) async {
    emit(state.copyWith(
      townsState: state.townsState.copyWith(isLoading: true),
    ));
    final response = await getTownsUseCase.call(regId);

    response.fold(
      (_) {},
      (success) async {
        if (success.towns.isNotEmpty) {
          emit(
            state.copyWith(
              townsState: state.townsState.copyWith(
                towns: success.towns,
                selectedTown: success.towns.first,
                isLoading: false,
              ),
              selectedAddress: SelectedAddress(
                governorate: state.governorateState.selectedGovernorate!,
                region: state.regionsState.selectedRegion!,
                town: success.towns.first,
              ),
            ),
          );
        }
      },
    );
  }

  void selectGovernorate(Governorate selectedGovernorate) {
    emit(
      state.copyWith(
        governorateState: state.governorateState
            .copyWith(selectedGovernorate: selectedGovernorate),
      ),
    );
  }

  void selectRegion(Region selectedRegion) {
    emit(
      state.copyWith(
        regionsState:
            state.regionsState.copyWith(selectedRegion: selectedRegion),
      ),
    );
  }

  void selectTown(Town selectedTown) {
    emit(
      state.copyWith(
          townsState: state.townsState.copyWith(selectedTown: selectedTown),
          selectedAddress: SelectedAddress(
            governorate: state.governorateState.selectedGovernorate!,
            region: state.regionsState.selectedRegion!,
            town: selectedTown,
          )),
    );
  }
}
