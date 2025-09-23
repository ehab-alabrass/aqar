import 'dart:developer';

import 'package:aqar/core/params/service_provider_param.dart';
import 'package:aqar/core/public_features/address/presentation/widget/governorate_form.dart';
import 'package:aqar/features/services/data/data_sources/remote/services_remote_datasource.dart';
import 'package:aqar/features/services/data/repositories/services_repository_impl.dart';
import 'package:aqar/features/services/domain/usecases/add_service_provider_use_case.dart';
import 'package:aqar/features/services/presentation/manager/cubits/add_service_provider_cubit.dart';
import 'package:aqar/features/services/presentation/pages/add_photo_service_provider_screen.dart';
import 'package:aqar/features/services/presentation/widgets/category_service_form.dart';
import 'package:aqar/features/services/presentation/widgets/service_provider_form.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../lujain/presentaition_layer/screenes/home.dart';

class AddServiceProviderScreen extends StatefulWidget {
  final int? categoryID;

  const AddServiceProviderScreen({super.key, required this.categoryID});

  @override
  State<StatefulWidget> createState() {
    return _AddServiceProviderScreen();
  }
}

class _AddServiceProviderScreen extends State<AddServiceProviderScreen> {
  final formState = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final paddingWidth = MediaQuery.of(context).size.width / 20;
    final paddingHeight = MediaQuery.of(context).size.height / 20;
    return Scaffold(
      appBar: AppBar(
        title: Text("إضافة مقدم خدمة"),
      ),
      body: BlocProvider(
        create: (context) {
          return AddServiceProviderCubit(
              addServiceProviderUseCase: AddServiceProviderUseCase(
                  servicesRepository: ServicesRepositoryImpl(
                      servicesRemoteDatasource:
                          ServicesRemoteDatasourceWithDio(dio: Dio()))))
            ..param = ServiceProviderParam.newParam(widget.categoryID);
        },
        child: BlocConsumer<AddServiceProviderCubit, AddServiceProviderState>(
            listener: (context, state) {
          if (State is AddServiceProviderSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text("تم أضافة اطلب بنجاح انتظر الرد"),
                backgroundColor: Colors.green));
            Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const Home()),
                (Route<dynamic> route) => false);
          }
        }, builder: (context, state) {
          return Stack(
            children: [
              Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: paddingWidth, vertical: paddingHeight),
                  child: Align(
                    alignment: Alignment.center,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          ServiceProviderForm(
                              formKey: formState,
                              onChanged: (value) {
                                setState(() {
                                  context
                                      .read<AddServiceProviderCubit>()
                                      .param = value;
                                  // context
                                  //     .read<AddServiceProviderCubit>()
                                  //     .param
                                  //     .descreption = value.descreption;
                                  // context
                                  //     .read<AddServiceProviderCubit>()
                                  //     .param
                                  //     .name = value.name;
                                  // context
                                  //     .read<AddServiceProviderCubit>()
                                  //     .param
                                  //     .mobile_number = value.mobile_number;
                                  // context
                                  //     .read<AddServiceProviderCubit>()
                                  //     .param
                                  //     .email = value.email;
                                });
                              },
                              serviceProviderParam: context
                                  .read<AddServiceProviderCubit>()
                                  .param),
                          GovernorateForm(
                            height: height,
                            listWidth: width,
                            listHeight: height,
                            onGovernorateChanged: (value) {
                              setState(() {
                                context
                                    .read<AddServiceProviderCubit>()
                                    .param
                                    .governorate_id = value.id;
                                log("${context.read<AddServiceProviderCubit>().param.governorate_id}");
                              });
                            },
                            param:
                                context.read<AddServiceProviderCubit>().param,
                          ),
                          widget.categoryID == null
                              ? CategoryServiceForm(
                                  height: height,
                                  listWidth: width,
                                  listHeight: height,
                                  onCategoryServiceChanged: (value) {
                                    setState(() {
                                      context
                                          .read<AddServiceProviderCubit>()
                                          .param
                                          .category_service_id = value.id;
                                      log("${context.read<AddServiceProviderCubit>().param.category_service_id}");
                                    });
                                  },
                                  param: context
                                      .read<AddServiceProviderCubit>()
                                      .param,
                                )
                              : Center(),
                          TextButton(
                              onPressed: () {
                                log(context
                                    .read<AddServiceProviderCubit>()
                                    .param
                                    .governorate_id
                                    .toString());
                                log(context
                                    .read<AddServiceProviderCubit>()
                                    .param
                                    .category_service_id
                                    .toString());
                                bool isValid =
                                    formState.currentState!.validate();
                                if (isValid) {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => AddImagesServiceProvider(
                                              param: context
                                                  .read<
                                                      AddServiceProviderCubit>()
                                                  .param)));
                                }
                              },
                              child: Text("التالي")),
                        ],
                      ),
                    ),
                  )),
            ],
          );
        }),
      ),
    );
  }
}
/*
* */
