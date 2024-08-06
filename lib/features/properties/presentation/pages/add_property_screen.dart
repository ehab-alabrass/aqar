import 'dart:developer';

import 'package:aqar/core/params/property_param.dart';
import 'package:aqar/core/utils/resources/DiscriptionViewModel.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/config_cubit.dart';
import 'package:aqar/features/properties/presentation/pages/add_photos_property_screen.dart';
import 'package:aqar/features/properties/presentation/widgets/choose_widget.dart';
import 'package:aqar/features/properties/presentation/widgets/list_of_elements_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;

class AddPropirty extends StatefulWidget {
  const AddPropirty({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AddPropirty();
  }
}

class _AddPropirty extends State<AddPropirty> {
  var formKey = GlobalKey<FormState>();
  int categoryIndex = 0;

  var descriptionViewModel = DescriptionViewModel.newDescription();
  var descriptionViewModelForCladding = DescriptionViewModel.newDescription();

  final List<dynamic> listRooms = [];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Align(
              alignment: Alignment.centerRight, child: Text("إضافة عرض")),
        ),
        body: BlocProvider(
          create: (context) {
            return di.obj<ConfigCubit>()..getConfig();
          },
          child: BlocBuilder<ConfigCubit, ConfigState>(
            builder: (context, state) {
              if (state is LoadingConfigState) {
                return CircularProgressIndicator();
              }
              if (state is SuccessConfigState) {
                return Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: width / 20, vertical: height / 50),
                    child: SingleChildScrollView(
                        child: Column(
                      children: [
                        Container(
                          height: height / 8,
                          padding: EdgeInsets.symmetric(vertical: height / 24),
                          child: Center(
                              child: ListOfElementsWidget(
                            widget: ListViewsTypes(
                                state.configEntity.msg.publicationTypeProperty!,
                                context.read<ConfigCubit>().colorsType,
                                width,
                                context,
                                "publication",
                                context.read<ConfigCubit>().param),
                          )),
                        ),
                        Container(
                          height: height / 8,
                          padding: EdgeInsets.symmetric(vertical: height / 24),
                          child: Center(
                              child: ListOfElementsWidget(
                            widget: ListViewsTypes(
                              state.configEntity.msg.categoryRealEstate!,
                              context
                                  .read<ConfigCubit>()
                                  .colorsCategoryRealEstate,
                              width,
                              context,
                              "category",
                              context.read<ConfigCubit>().param,
                            ),
                          )),
                        ),
                        Container(
                          height: height / 8,
                          padding: EdgeInsets.symmetric(vertical: height / 24),
                          child: Center(
                              child: ListOfElementsWidget(
                            widget: ListViewsTypes(
                                state.configEntity.msg
                                    .categoryRealEstate![categoryIndex].has!,
                                context
                                    .read<ConfigCubit>()
                                    .colorsCategoryRealEstateHas,
                                width,
                                context,
                                "categoryHas",
                                context.read<ConfigCubit>().param),
                          )),
                        ),
                        Container(
                          height: height / 8,
                          padding: EdgeInsets.symmetric(vertical: height / 24),
                          child: Center(
                              child: ListOfElementsWidget(
                            widget: ListViewsTypes(
                                state.configEntity.msg.ownershipType!,
                                context.read<ConfigCubit>().colorsOwnerShip,
                                width,
                                context,
                                "ownership",
                                context.read<ConfigCubit>().param),
                          )),
                        ),
                        Container(
                          height: height / 8,
                          padding: EdgeInsets.symmetric(vertical: height / 24),
                          child: Center(
                              child: ListOfElementsWidget(
                            widget: ListViewsTypes(
                                state.configEntity.msg.claddingLevel!,
                                context.read<ConfigCubit>().colorsCladdingLevel,
                                width,
                                context,
                                "cladding",
                                context.read<ConfigCubit>().param),
                          )),
                        ),
                        TextButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (_)
                              {
                                return AddImagesProperty(param: context.read<ConfigCubit>().param);
                              }
                          ));
                        }, child: Text('التالي')),
                      ],
                    )));
              }
              return Center();
            },
          ),
        ));
  }

  Widget sessionText(String text) {
    return Align(
      child: Text(text),
    );
  }

  Widget ListViewsTypes(List<dynamic> items, List<bool> state, double width,
      BuildContext context, String name, PropertyParam param) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) => TypeComponent(
        width: width,
        onPressed: () {
          context.read<ConfigCubit>().changeStateColor(index, state);

          if (name == "publication") {
            param.typePublicationId = items[index].id;

          } else if (name == "category") {
            context.read<ConfigCubit>().makeListStates(
                context.read<ConfigCubit>().has[index].has,
                context.read<ConfigCubit>().colorsCategoryRealEstateHas);
            param.categoryRealEstateTypeId = items[index].has[0].id;
            categoryIndex = index;
          } else if (name == "categoryHas") {
            param.categoryRealEstateTypeId = items[index].id;
          } else if (name == "ownership") {
            param.typeOwnerId = items[index].id;
          } else {
            param.claddingLevelId = items[index].id;
          }
          setState(() {});
        },
        text: name == "cladding" ? items[index].name : items[index].type,
        state: state[index],
      ),
      itemCount: items.length,
    );
  }
}
