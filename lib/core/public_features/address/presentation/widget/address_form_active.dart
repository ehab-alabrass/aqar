import 'dart:ui';

import 'package:aqar/core/public_features/address/data/data_sources/remote/address_remote_data_source.dart';
import 'package:aqar/core/public_features/address/data/repositories/address_repository_impl.dart';
import 'package:aqar/core/public_features/address/domain/entities/governorate_entity.dart';
import 'package:aqar/core/public_features/address/domain/entities/option.dart';
import 'package:aqar/core/public_features/address/domain/entities/region_entity.dart';
import 'package:aqar/core/public_features/address/domain/entities/town_entity.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_governorate_use_case.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_regions_use_case.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_towns_use_case.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_active_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_active_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_active_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_active_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_active_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_active_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_active_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_active_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_active_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_form_state.dart';
import 'package:aqar/core/public_features/address/presentation/widget/address_choose_field.dart';
import 'package:aqar/features/profile/presentation/manager/cubits/add_user_cubit.dart';
import 'package:dio/dio.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_governorate_active_use_case.dart';
import '../../domain/usecases/get_regions_active_use_case.dart';
import '../../domain/usecases/get_towns_active_use_case.dart';

class AddressFormActive extends StatefulWidget {
  final double height;
  final double listWidth;
  final double listHeight;
  final ValueChanged<SelectedAddress> onAddressChange;

  const AddressFormActive({
    super.key,
    required this.height,
    required this.listWidth,
    required this.listHeight,
    required this.onAddressChange,
  });

  @override
  State<StatefulWidget> createState() {
    return _AddressForm();
  }
}

class _AddressForm extends State<AddressFormActive> {
  bool arrowGov = false;
  bool arrowReg = false;
  bool arrowTown = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddressFormActiveCubit(
        GetGovernorateActiveUseCase(
          addressRepository: AddressRepositoryImpl(
            addressRemoteDataSource: AddressRemoteDataSourceWithDio(
              dio: Dio(),
            ),
          ),
        ),
        GetRegionsActiveUseCase(
          addressRepository: AddressRepositoryImpl(
            addressRemoteDataSource: AddressRemoteDataSourceWithDio(
              dio: Dio(),
            ),
          ),
        ),
        GetTownsActiveUseCase(
          addressRepository: AddressRepositoryImpl(
            addressRemoteDataSource: AddressRemoteDataSourceWithDio(
              dio: Dio(),
            ),
          ),
        ),
      ),
      child: Builder(
          builder: (context) =>
              BlocConsumer<AddressFormActiveCubit, AddressFormState>(
                listener: (context, state) {
                  if (state.selectedAddress != null) {
                    widget.onAddressChange(state.selectedAddress!);
                  }
                },
                listenWhen: (previous, current) =>
                    previous.selectedAddress != current.selectedAddress &&
                    current.selectedAddress != null,
                builder: (context, state) {
                  final governorateState = state.governorateState;
                  final regionState = state.regionsState;
                  final townsState = state.townsState;
                  return governorateState.isLoading
                      ? const CircularProgressIndicator()
                      : Column(
                          children: [
                            AddressChoose(
                                height: widget.height / 50,
                                status: arrowGov,
                                onPressed: () {
                                  setState(() {
                                    arrowGov = true;
                                    _showListDialog(context,
                                        alertDialogTitle: "title",
                                        items: governorateState.governorates,
                                        onItemSelected: (item) {
                                      setState(() {
                                        arrowGov = false;
                                      });
                                      context
                                          .read<AddressFormActiveCubit>()
                                          .selectGovernorate(
                                              item as Governorate);
                                      context
                                          .read<AddressFormActiveCubit>()
                                          .getRegions(item.id);
                                    });
                                  });
                                },
                                name:
                                    governorateState.selectedGovernorate!.name),
                            if (regionState.regions.isEmpty)
                              const SizedBox()
                            else if (regionState.isLoading)
                              const CircularProgressIndicator()
                            else
                              AddressChoose(
                                  height: widget.height / 50,
                                  status: arrowReg,
                                  onPressed: () {
                                    setState(() {
                                      arrowReg = true;
                                      _showListDialog(
                                        context,
                                        alertDialogTitle: "title",
                                        items: regionState.regions,
                                        onItemSelected: (item) {
                                          setState(() {
                                            arrowReg = false;
                                          });
                                          context
                                              .read<AddressFormActiveCubit>()
                                              .selectRegion(item as Region);
                                          context
                                              .read<AddressFormActiveCubit>()
                                              .getTowns(item.id);
                                        },
                                      );
                                    });
                                  },
                                  name: regionState.selectedRegion!.name),
                            if (townsState.towns.isEmpty)
                              const SizedBox()
                            else if (townsState.isLoading)
                              const CircularProgressIndicator()
                            else
                              AddressChoose(
                                  height: widget.height / 50,
                                  status: arrowTown,
                                  onPressed: () {
                                    setState(() {
                                      arrowTown = true;
                                      _showListDialog(context,
                                          alertDialogTitle: "title",
                                          items: townsState.towns,
                                          onItemSelected: (item) {
                                        setState(() {
                                          arrowTown = false;
                                        });
                                        context
                                            .read<AddressFormActiveCubit>()
                                            .selectTown(item as Town);
                                      });
                                    });
                                  },
                                  name: townsState.selectedTown!.name),
                          ],
                        );
                },
              )),
    );
  }

  void _showListDialog(
    BuildContext ctx, {
    required String alertDialogTitle,
    required List<Option> items,
    required ValueChanged<Option> onItemSelected,
  }) {
    final alert = AlertDialog(
        title: Center(child: Text(alertDialogTitle)),
        alignment: Alignment.center,
        content: Container(
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.all(20),
            width: widget.listWidth / 4,
            height: widget.listHeight * 0.5,
            child: ListView.builder(
              itemBuilder: (context, index) => TextButton(
                onPressed: () async {
                  onItemSelected(items[index]);
                  if (ctx
                          .read<AddressFormActiveCubit>()
                          .state
                          .selectedAddress !=
                      null) {
                    widget.onAddressChange(ctx
                        .read<AddressFormActiveCubit>()
                        .state
                        .selectedAddress!);
                  }
                  Navigator.pop(context);
                },
                child: Text(items[index].name),
              ),
              itemCount: items.length,
            )));

    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return alert;
        });
  }
}
