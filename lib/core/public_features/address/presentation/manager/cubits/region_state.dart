part of 'region_cubit.dart';

@immutable
abstract class RegionState {}

class RegionInitial extends RegionState {}
class LoadingRegionState extends RegionState{}
class SuccessRegionState extends RegionState{
  final RegionEntity regionEntity;

  SuccessRegionState({required this.regionEntity});
}
class FailedRegionState extends RegionState{}
class EmptyRegionState extends RegionState{}
