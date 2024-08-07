import 'package:aqar/core/public_features/address/domain/entities/governorate_entity.dart';
import 'package:aqar/core/public_features/address/domain/entities/region_entity.dart';
import 'package:aqar/core/public_features/address/domain/entities/town_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'address_form_state.freezed.dart';

@freezed
class AddressFormState with _$AddressFormState {
  const factory AddressFormState({
    required GovernorateState governorateState,
    required RegionsState regionsState,
    required TownsState townsState,
    SelectedAddress? selectedAddress,
  }) = _AddressFormState;

  const AddressFormState._();

  factory AddressFormState.initial() => const AddressFormState(
        governorateState: GovernorateState(
          governorates: [],
        ),
        regionsState: RegionsState(
          regions: [],
        ),
        townsState: TownsState(towns: []),
      );
}

@freezed
class GovernorateState with _$GovernorateState {
  const factory GovernorateState({
    required List<Governorate> governorates,
    Governorate? selectedGovernorate,
    @Default(false) bool isLoading,
  }) = _GovernorateState;
}

@freezed
class RegionsState with _$RegionsState {
  const factory RegionsState({
    required List<Region> regions,
    Region? selectedRegion,
    @Default(false) bool isLoading,
  }) = _RegionsState;
}

@freezed
class TownsState with _$TownsState {
  const factory TownsState({
    required List<Town> towns,
    Town? selectedTown,
    @Default(false) bool isLoading,
  }) = _TownState;
}

@freezed
class SelectedAddress with _$SelectedAddress {
  const factory SelectedAddress({
    required Governorate governorate,
    required Region region,
    required Town town,
  }) = _SelectedAddress;
}
