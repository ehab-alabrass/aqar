import 'dart:developer';

import 'package:aqar/core/params/cladding_param.dart';
import 'package:aqar/core/public_features/address/presentation/widget/address_form.dart';
import 'package:aqar/core/public_features/address/presentation/widget/address_form_active.dart';
import 'package:aqar/features/cladding/data/data_sources/remote/cladding_remote_data_source.dart';
import 'package:aqar/features/cladding/data/repositories/cladding_repository_impl.dart';
import 'package:aqar/features/cladding/domain/repositories/cladding_repository.dart';
import 'package:aqar/features/cladding/domain/use_cases/add_cladding_request_use_case.dart';
import 'package:aqar/features/cladding/domain/use_cases/get_cladding_config_use_case.dart';
import 'package:aqar/features/cladding/presentation/manager/cubits/add/add_cladding_request_cubit.dart';
import 'package:aqar/features/cladding/presentation/manager/cubits/config/cladding_config_cubit.dart';
import 'package:aqar/features/properties/presentation/widgets/choose_widget.dart';
import 'package:aqar/features/properties/presentation/widgets/list_of_elements_widget.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../lujain/presentaition_layer/screenes/home.dart';

class AddCladding extends StatefulWidget {
  final double height;
  final double width;

  const AddCladding({super.key, required this.height, required this.width});

  @override
  State<StatefulWidget> createState() {
    return _AddCladding();
  }
}

class _AddCladding extends State<AddCladding> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (ctx) {
        return CladdingConfigCubit(
            getCladdingConfigUseCase: GetCladdingConfigUseCase(
                claddingRepository: CladdingRepositoryImpl(
                    claddingRemoteDataSource:
                        CladdingRemoteDataSourceWithDio(dio: Dio()))))
          ..getConfig();
      },
      child: BlocBuilder<CladdingConfigCubit, CladdingConfigState>(
        builder: (context, state) {
          if (state is CladdingConfigLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state is CladdingConfigSuccess) {
            return Column(
              children: [
                Container(
                  height: widget.height / 8,
                  padding: EdgeInsets.symmetric(vertical: widget.height / 24),
                  child: Center(
                      child: ListOfElementsWidget(
                    widget: ListViewsTypes(
                        state.claddingEntity.data.pledgeType,
                        context.read<CladdingConfigCubit>().colorsPledgeType,
                        widget.width,
                        context,
                        "pledge",
                        context.read<CladdingConfigCubit>().param),
                  )),
                ),
                Container(
                  height: widget.height / 8,
                  padding: EdgeInsets.symmetric(vertical: widget.height / 24),
                  child: Center(
                      child: ListOfElementsWidget(
                    widget: ListViewsTypes(
                        state.claddingEntity.data.ownershipType,
                        context.read<CladdingConfigCubit>().colorsOwnerShipType,
                        widget.width,
                        context,
                        "owner",
                        context.read<CladdingConfigCubit>().param),
                  )),
                ),
                Container(
                  height: widget.height / 8,
                  padding: EdgeInsets.symmetric(vertical: widget.height / 24),
                  child: Center(
                      child: ListOfElementsWidget(
                    widget: ListViewsTypes(
                        state.claddingEntity.data.categoryRealEstate,
                        context
                            .read<CladdingConfigCubit>()
                            .colorsCategoryRealEstateType,
                        widget.width,
                        context,
                        "category",
                        context.read<CladdingConfigCubit>().param),
                  )),
                ),
                AddressFormActive(
                    height: widget.height,
                    listWidth: widget.width,
                    listHeight: widget.height,
                    onAddressChange: (value) {
                      context.read<CladdingConfigCubit>().param.setGov(
                            value.governorate.id,
                          );

                      context.read<CladdingConfigCubit>().param.setReg(
                            value.region.id,
                          );
                      context
                          .read<CladdingConfigCubit>()
                          .param
                          .setTown(value.town.id);
                    }),
                BlocProvider(
                  create: (_) {
                    return AddCladdingRequestCubit(
                        addCladdingRequestUseCase: AddCladdingRequestUseCase(
                            claddingRepository: CladdingRepositoryImpl(
                                claddingRemoteDataSource:
                                    CladdingRemoteDataSourceWithDio(
                                        dio: Dio()))),
                        param: context.read<CladdingConfigCubit>().param);
                  },
                  child: BlocConsumer<AddCladdingRequestCubit,
                      AddCladdingRequestState>(
                    listener: (context, state) {
                      if (state is AddCladdingRequestFailed) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(state.message),
                          backgroundColor: Colors.red,
                        ));
                      }
                      if (state is AddCladdingRequestSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("تم أضافة اطلب بنجاح انتظر الرد"),
                                backgroundColor: Colors.green));
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Home()),
                            (Route<dynamic> route) => false);
                      }
                    },
                    builder: (context, state) {
                      return TextButton(
                          onPressed: () async {
                            await context
                                .read<AddCladdingRequestCubit>()
                                .addCladdingRequest();
                          },
                          child: (state is AddCladdingRequestLoading)
                              ? const CircularProgressIndicator()
                              : Text("إرسال الطلب"));
                    },
                  ),
                ),
              ],
            );
          }
          return Center(
            child: Text(
              "حدث خطأ ما",
              style: TextStyle(fontSize: 100),
            ),
          );
        },
      ),
    );
  }

  Widget sessionText(String text) {
    return Text(text);
  }

  Widget ListViewsTypes(List<dynamic> items, List<bool> state, double width,
      BuildContext context, String name, CladdingParam param) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) => TypeComponent(
        width: width,
        onPressed: () {
          if (name == "category") {
            context.read<CladdingConfigCubit>().changeStateColor(index, state);
            param.category_real_estate_type_id = items[index].id;
          } else if (name == "pledge") {
            context.read<CladdingConfigCubit>().changeStateColor(index, state);

            param.pledge_type_id = items[index].id;
          } else if (name == "owner") {
            context.read<CladdingConfigCubit>().changeStateColor(index, state);
            param.type_owner_id = items[index].id;
          }
          setState(() {});
        },
        text: name == "pledge" ? items[index].name : items[index].type,
        state: state[index],
      ),
      itemCount: items.length,
    );
  }
}
