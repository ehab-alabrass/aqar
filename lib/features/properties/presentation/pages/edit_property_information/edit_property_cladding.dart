import 'dart:developer';

import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/features/lujain/constants/icons.dart';

import 'package:aqar/features/properties/domian/entities/config_entity.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/config_cubit.dart';
import 'package:aqar/features/properties/presentation/pages/add_photos_property_screen.dart';
import 'package:aqar/features/properties/presentation/widgets/choose_widget.dart';
import 'package:aqar/features/properties/presentation/widgets/list_of_elements_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;

class EditPropertyCladding extends StatefulWidget {
  const EditPropertyCladding({super.key});

  @override
  State<StatefulWidget> createState() {
    return _EditPropertyCladding();
  }
}

class _EditPropertyCladding extends State<EditPropertyCladding> {
  var formKey = GlobalKey<FormState>();
  int categoryIndex = 0;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
        appBar: AppBar(
          title: Text("تعديل مستوى الإكساء"),
          actions: [BackArrowIcon(context)],
        ),
        body: BlocProvider(
          create: (context) {
            return di.obj<ConfigCubit>()..getConfig();
          },
          child: BlocBuilder<ConfigCubit, ConfigState>(
            builder: (context, state) {
              if (state is LoadingConfigState) {
                return const Center(
                    child: CircularProgressIndicator(
                  color: AppColors.myBlue,
                ));
              }
              if (state is SuccessConfigState) {
                return Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: width / 20, vertical: height / 50),
                    child: SingleChildScrollView(
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sessionText("مستوى الإكساء "),
                                Container(
                                  height: height / 8,
                                  padding: EdgeInsets.symmetric(
                                      vertical: height / 24),
                                  child: Center(
                                      child: ListOfElementsWidget(
                                    widget: ListViewsTypes(
                                        state.configEntity.msg.claddingLevel!,
                                        context
                                            .read<ConfigCubit>()
                                            .colorsCladdingLevel,
                                        width,
                                        context,
                                        "cladding",
                                        context.read<ConfigCubit>().param),
                                  )),
                                ),
                              ],
                            ),

                            /////////////////////last components //////////////////
                          ],
                        ),
                        Center(
                            child: TextButton(
                                onPressed: () {
                                  bool isValid =
                                      formKey.currentState!.validate();
                                  if (isValid) {
                                    if (context
                                        .read<ConfigCubit>()
                                        .param
                                        .direction
                                        .isEmpty) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(const SnackBar(
                                              content: Text(
                                                  "يجب إختيار اتجاه واحد على الأقل ")));
                                    } else {
                                      Navigator.push(context,
                                          MaterialPageRoute(builder: (_) {
                                        return AddImagesProperty(
                                            param: context
                                                .read<ConfigCubit>()
                                                .param);
                                      }));
                                    }
                                  }
                                },
                                child: Text('التالي')))
                      ],
                    )));
              }
              if (state is FailedConfigState) {
                return const Center(child: Text("حدث خطأ ما حاول مجددا"));
              }
              return const Center();
            },
          ),
        ));
  }

  Widget sessionText(String text) {
    return Text(text);
  }

  Widget ListViewsTypes(List<dynamic> items, List<bool> state, double width,
      BuildContext context, String name, PropertyParam param) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) => TypeComponent(
        width: width,
        onPressed: () {
          if (name == "publication") {
            context.read<ConfigCubit>().changeStateColor(index, state);
            param.typePublicationId = items[index].id;
          } else if (name == "category") {
            context.read<ConfigCubit>().changeStateColor(index, state);
            context.read<ConfigCubit>().makeListStates(
                context.read<ConfigCubit>().has[index].has,
                context.read<ConfigCubit>().colorsCategoryRealEstateHas);
            param.categoryRealEstateTypeId = items[index].has[0].id;
            context.read<ConfigCubit>().categoryID = items[index].id;
            categoryIndex = index;
          } else if (name == "categoryHas") {
            context.read<ConfigCubit>().changeStateColor(index, state);
            param.categoryRealEstateTypeId = items[index].id;
          } else if (name == "ownership") {
            context.read<ConfigCubit>().changeStateColor(index, state);
            param.typeOwnerId = items[index].id;
          } else if (name == "rent") {
            context.read<ConfigCubit>().changeStateColor(index, state);
            param.rentalPeriod = items[index].id;
            log(param.rentalPeriod.toString());
          } else if (name == "cladding") {
            context.read<ConfigCubit>().changeStateColor(index, state);
            param.claddingLevelId = items[index].id;
          } else if (name == "direction") {
            if (context.read<ConfigCubit>().colorsDirections[index]) {
              param.direction.remove(items[index].id);
            } else {
              param.direction.add(items[index].id);
            }

            context.read<ConfigCubit>().changeOneItemColor(index, state);
          } else if (name == "virtues") {
            if (context.read<ConfigCubit>().colorsVirtues[index]) {
              param.serviceAndVirtues.remove(items[index].id);
            } else {
              param.serviceAndVirtues.add(items[index].id);
            }

            context.read<ConfigCubit>().changeOneItemColor(index, state);
          }
          setState(() {});
        },
        text: name == "cladding"
            ? items[index].name
            : name == "rent"
                ? items[index].period
                : items[index].type,
        state: state[index],
      ),
      itemCount: items.length,
    );
  }

  Widget listOfRooms(List<RoomType> rooms, BuildContext context) {
    return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              sessionText(rooms[index].type.toString()),
              Container(
                  color: AppColors.myGray2,
                  child: Row(
                    children: [
                      IconButton(
                          onPressed: () {
                            context
                                .read<ConfigCubit>()
                                .param
                                .rooms[index]
                                .number++;
                            setState(() {});
                          },
                          icon: const Icon(Icons.add)),
                      Text(context
                          .read<ConfigCubit>()
                          .param
                          .rooms[index]
                          .number
                          .toString()),
                      IconButton(
                          onPressed: () {
                            if (context
                                    .read<ConfigCubit>()
                                    .param
                                    .rooms[index]
                                    .number !=
                                0) {
                              context
                                  .read<ConfigCubit>()
                                  .param
                                  .rooms[index]
                                  .number--;
                              setState(() {});
                            }
                          },
                          icon: const Icon(Icons.remove)),
                    ],
                  )),
            ],
          );
        },
        separatorBuilder: (context, index) {
          return const SizedBox(
            height: 10,
          );
        },
        itemCount: rooms.length);
  }
}
