part of 'town_cubit.dart';

@immutable
abstract class TownState {}

class TownInitial extends TownState {}
class LoadingTownState extends TownState{}
class SuccessTownState extends TownState{
  final TownEntity townEntity;

  SuccessTownState({required this.townEntity});
}
class FailedTownState extends TownState{}

