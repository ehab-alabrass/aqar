import 'dart:developer';

import 'package:aqar/core/params/user_param.dart';
import 'package:aqar/core/public_features/address/data/data_sources/remote/address_remote_data_source.dart';
import 'package:aqar/core/public_features/address/data/repositories/address_repository_impl.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_governorate_use_case.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_regions_use_case.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_towns_use_case.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/address_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/region_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/widget/address_choose_field.dart';
import 'package:aqar/features/profile/presentation/manager/cubits/add_user_cubit.dart';
import 'package:date_format/date_format.dart';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressForm extends StatefulWidget {
  final AddUserCubit param;
  final double height;
  final double listWidth;
  final double listHeight;

  const AddressForm({
    super.key,
    required this.height,
    required this.listWidth,
    required this.listHeight,
    required this.param,
  });

  @override
  State<StatefulWidget> createState() {
    return _AddressForm();
  }
}

class _AddressForm extends State<AddressForm> {
  bool arrowGov = false;
  bool arrowReg = false;
  bool arrowTown = false;

  @override
  Widget build(BuildContext context) {
    RegionCubit regionCubit = RegionCubit(
        getRegionsUseCase: GetRegionsUseCase(
            addressRepository: AddressRepositoryImpl(
                addressRemoteDataSource:
                    AddressRemoteDataSourceWithDio(dio: Dio()))),
        userParam: widget.param.userParam);
    return BlocProvider(
        create: (context) => AddressCubit(
            getGovernoratesUseCase: GetGovernorateUseCase(
                addressRepository: AddressRepositoryImpl(
                    addressRemoteDataSource:
                        AddressRemoteDataSourceWithDio(dio: Dio()))),
            userParam: widget.param.userParam)
          ..getGovernorate(),
        child: BlocBuilder<AddressCubit, AddressState>(
          builder: (context, state) {
            if (state is LoadingGovernorateState) {
              return CircularProgressIndicator();
            } else if (state is SuccessGovernorateState) {
              return Column(
                children: [
                  AddressChoose(
                      height: widget.height / 50,
                      status: arrowGov,
                      onPressed: () {
                        setState(() {
                          arrowGov = !arrowGov;
                        });

                        _showListGov(
                          context,
                          'المحافظات',
                          state.governorateEntity.governorates,
                          context.read<AddressCubit>(),
                          "gov",
                          regionCubit,
                        );
                      },
                      name: context.read<AddressCubit>().govName),
                  BlocProvider(
                    create: (context) {
                      log(widget.param.userParam.governorateId.toString());
                      return regionCubit
                        ..getRegions(widget.param.userParam.governorateId!);
                    },
                    child: BlocBuilder<RegionCubit, RegionState>(
                        builder: (context, state) {
                      if (state is LoadingRegionState) {
                        log("loadingState");
                        return CircularProgressIndicator();
                      } else if (state is SuccessRegionState) {
                        log("SuccessState");
                        log(state.regionEntity.regions.toString());
                        return AddressChoose(
                          height: widget.height / 50,
                          status: arrowReg,
                          onPressed: () {
                            setState(() {
                              arrowReg = !arrowReg;
                            });

                            _showListReg(
                              context,
                              'المناطق',
                              state.regionEntity.regions,
                              "reg",
                              context.read<RegionCubit>(),
                            );
                          },
                          name: context.read<RegionCubit>().regName,
                        );
                      }
                      return Center();
                    }),
                  )
                ],
              );
            }
            return Center();
          },
        ));
  }

  void _showListGov(BuildContext context, String title, dynamic item,
      AddressCubit cubit, String text, RegionCubit regCubit) {
    var alert = AlertDialog(
      title: Center(child: Text(title)),
      //  titlePadding: EdgeInsets.only(left: listWidth*0.6),

      alignment: Alignment.center,
      content: buildListGov(context, item, cubit, text, regCubit),
    );

    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return alert;
        });
  }

  Widget buildListGov(BuildContext context, List<dynamic> items,
      AddressCubit cubit, String text, RegionCubit regCubit) {
    return Container(
        alignment: Alignment.topCenter,
        padding: const EdgeInsets.all(20),
        width: widget.listWidth / 4,
        height: widget.listHeight * 0.5,
        child: ListView.builder(
          itemBuilder: (context, index) => TextButton(
            onPressed: () async {
              arrowGov = !arrowGov;
              cubit.govName = items[index].name;
              widget.param.userParam.setGovId(items[index].id);
              regCubit.getRegions(widget.param.userParam.governorateId!);
              setState(() {});

              Navigator.pop(context);
            },
            child: Text('${items[index].name}'),
          ),
          itemCount: items.length,
        ));
  }

  void _showListReg(BuildContext context, String title, dynamic item,
      String text, RegionCubit regCubit) {
    var alert = AlertDialog(
      title: Center(child: Text(title)),
      //  titlePadding: EdgeInsets.only(left: listWidth*0.6),

      alignment: Alignment.center,
      content: buildListReg(context, item, text, regCubit),
    );

    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return alert;
        });
  }

  Widget buildListReg(BuildContext context, List<dynamic> items, String text,
      RegionCubit regCubit) {
    return Container(
        alignment: Alignment.topCenter,
        padding: const EdgeInsets.all(20),
        width: widget.listWidth / 4,
        height: widget.listHeight * 0.5,
        child: ListView.builder(
          itemBuilder: (context, index) => TextButton(
            onPressed: () async {},
            child: Text('${items[index].name}'),
          ),
          itemCount: items.length,
        ));
  }
}
