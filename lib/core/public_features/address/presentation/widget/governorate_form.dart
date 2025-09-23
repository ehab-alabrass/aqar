import 'package:aqar/core/params/service_provider_param.dart';
import 'package:aqar/core/public_features/address/data/data_sources/remote/address_remote_data_source.dart';
import 'package:aqar/core/public_features/address/data/repositories/address_repository_impl.dart';
import 'package:aqar/core/public_features/address/domain/entities/governorate_entity.dart';
import 'package:aqar/core/public_features/address/domain/usecases/get_governorate_use_case.dart';
import 'package:aqar/core/public_features/address/presentation/manager/cubits/governorate/governorate_cubit.dart';
import 'package:aqar/core/public_features/address/presentation/widget/address_choose_field.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GovernorateForm extends StatefulWidget {
  final ServiceProviderParam param;
  final double height;
  final double listWidth;
  final double listHeight;
  final ValueChanged<Governorate> onGovernorateChanged;

  const GovernorateForm(
      {super.key,
      required this.height,
      required this.listWidth,
      required this.listHeight,
      required this.onGovernorateChanged,
      required this.param});

  @override
  State<StatefulWidget> createState() {
    return _GovernorateForm();
  }
}

class _GovernorateForm extends State<GovernorateForm> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return GovernorateCubit(
            getGovernorateUseCase: GetGovernorateUseCase(
                addressRepository: AddressRepositoryImpl(
                    addressRemoteDataSource:
                        AddressRemoteDataSourceWithDio(dio: Dio()))))
          ..getGovernorate();
      },
      child: BlocConsumer<GovernorateCubit, GovernorateState>(
        listener: (context, state) {
          if (state is GovernorateSuccess) {
            widget.param.governorate_id =
                state.governorates.governorates.first.id;
          }
        },
        builder: (context, state) {
          if (state is GovernorateLoading) {
            return CircularProgressIndicator();
          }
          if (state is GovernorateSuccess) {
            return AddressChoose(
                height: widget.height / 15,
                status: false,
                onPressed: () {
                  _showListDialog(context,
                      alertDialogTitle: "المحافظات",
                      items: state.governorates.governorates,
                      onItemSelected: (item) {});
                },
                name: context.read<GovernorateCubit>().govName);
          }
          return Center();
        },
      ),
    );
  }

  void _showListDialog(
    BuildContext ctx, {
    required String alertDialogTitle,
    required List<Governorate> items,
    required ValueChanged<Governorate> onItemSelected,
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
                  ctx.read<GovernorateCubit>().govName = items[index].name;
                  onItemSelected(items[index]);
                  widget.onGovernorateChanged(items[index]);
                  setState(() {});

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
