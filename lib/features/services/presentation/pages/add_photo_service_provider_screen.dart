import 'dart:developer';

import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/core/params/service_provider_param.dart';
import 'package:aqar/core/public_manager/cubits/ImagePickerController/image_picker_controller_cubit.dart';
import 'package:aqar/core/utils/constatnts/app_constants.dart';
import 'package:aqar/core/utils/image_picker_utils.dart';
import 'package:aqar/features/properties/data/data_sources/remote/property_remote_data_source.dart';
import 'package:aqar/features/properties/data/repository/property_repository_impl.dart';
import 'package:aqar/features/properties/domian/usecases/add_property_use_case.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/requests/add_property_cubit.dart';
import 'package:aqar/features/properties/presentation/widgets/pick_image_from_gallary.dart';
import 'package:aqar/features/services/data/data_sources/remote/services_remote_datasource.dart';
import 'package:aqar/features/services/data/repositories/services_repository_impl.dart';
import 'package:aqar/features/services/domain/usecases/add_service_provider_use_case.dart';
import 'package:aqar/features/services/presentation/manager/cubits/add_service_provider_cubit.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../lujain/presentaition_layer/screenes/home.dart';

class AddImagesServiceProvider extends StatelessWidget {
  final ServiceProviderParam param;
  final imagePick = ImagePickerControllerCubit(ImagePickerUtils());
  final imagePick2 = ImagePickerControllerCubit(ImagePickerUtils());
  final ImageProvider image = const AssetImage("assets/images/plus.png");

  AddImagesServiceProvider({super.key, required this.param});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
        body: Padding(
            padding: EdgeInsets.symmetric(vertical: height / 20),
            child: SingleChildScrollView(
                child: Column(
              children: [
                BlocProvider(
                    create: (context) {
                      return imagePick;
                    },
                    child: Column(
                      children: [
                        const Text(AppConstants.serviceProviderBusinessPhotos),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            PickImageFromGallary(
                              imagePickerControllerCubit: imagePick,
                              width: width,
                              height: height,
                              onPressedAdd: () {
                                imagePick.addImage(0);
                              },
                              onPressedDelete: () {
                                imagePick.deleteImage(0);
                              },
                              index: 0,
                            ),
                            PickImageFromGallary(
                              imagePickerControllerCubit: imagePick,
                              width: width,
                              height: height,
                              onPressedAdd: () {
                                imagePick.addImage(1);
                              },
                              onPressedDelete: () {
                                imagePick.deleteImage(1);
                              },
                              index: 1,
                            )
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            PickImageFromGallary(
                              imagePickerControllerCubit: imagePick,
                              width: width,
                              height: height,
                              onPressedAdd: () {
                                imagePick.addImage(2);
                              },
                              onPressedDelete: () {
                                imagePick.deleteImage(2);
                              },
                              index: 2,
                            ),
                            PickImageFromGallary(
                              imagePickerControllerCubit: imagePick,
                              width: width,
                              height: height,
                              onPressedAdd: () {
                                imagePick.addImage(3);
                              },
                              onPressedDelete: () {
                                imagePick.deleteImage(3);
                              },
                              index: 3,
                            )
                          ],
                        ),
                        const Text(
                            AppConstants.serviceProviderIdentificationPapers),
                      ],
                    )),
                BlocProvider(
                  create: (context) => imagePick2,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          PickImageFromGallary(
                            imagePickerControllerCubit: imagePick2,
                            width: width,
                            height: height,
                            onPressedAdd: () {
                              imagePick2.addImage(0);
                            },
                            onPressedDelete: () {
                              imagePick2.deleteImage(0);
                            },
                            index: 0,
                          ),
                          PickImageFromGallary(
                            imagePickerControllerCubit: imagePick2,
                            width: width,
                            height: height,
                            onPressedAdd: () {
                              imagePick2.addImage(1);
                            },
                            onPressedDelete: () {
                              imagePick2.deleteImage(1);
                            },
                            index: 1,
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                BlocProvider(
                  create: (ctx) => AddServiceProviderCubit(
                    addServiceProviderUseCase: AddServiceProviderUseCase(
                        servicesRepository: ServicesRepositoryImpl(
                            servicesRemoteDatasource:
                                ServicesRemoteDatasourceWithDio(dio: Dio()))),
                  )..param = param,
                  child: BlocConsumer<AddServiceProviderCubit,
                      AddServiceProviderState>(
                    listener: (context, state) {
                      if (state is AddServiceProviderSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            backgroundColor: AppColors.myGreen,
                            content: Text("تم أضافة الطلب بنجاح")));
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Home()),
                            (Route<dynamic> route) => false);
                      }
                      if (state is AddServiceProviderFailed) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            backgroundColor: Colors.red,
                            content: Text(state.message)));
                      }
                    },
                    builder: (context, state) {
                      return TextButton(
                        child: (state is AddServiceProviderLoading)
                            ? CircularProgressIndicator()
                            : Text(
                                'إرسال',
                                style: TextStyle(color: Colors.white),
                              ),
                        style:
                            TextButton.styleFrom(backgroundColor: Colors.blue),
                        onPressed: () {
                          log("${param.category_service_id}\n"
                              "${param.governorate_id}\n"
                              "${param.name}\n"
                              "${param.email}\n"
                              "${param.mobile_number}\n"
                              "${param.descreption}\n");
                          if (imagePick.files[0] == null &&
                                  imagePick.files[1] == null &&
                                  imagePick.files[2] == null &&
                                  imagePick.files[3] == null ||
                              imagePick2.files[0] == null &&
                                  imagePick2.files[1] == null) {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(const SnackBar(
                              content:
                                  Text('يجب إدخال صورة على الأقل لكل نوع '),
                              backgroundColor: Colors.red,
                            ));
                          } else {
                            context
                                .read<AddServiceProviderCubit>()
                                .addServiceProvider(
                                    imagePick2.files, imagePick.files);

                            log('done');
                          }
                        },
                      );
                    },
                  ),
                ),
              ],
            ))));
  }
}
