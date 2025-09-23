import 'dart:developer';

import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:aqar/core/params/search_param.dart';
import 'package:aqar/core/public_features/address/presentation/widget/address_form_active.dart';
import 'package:aqar/core/public_features/search/presentation/manager/cubits/get_config/get_search_config_cubit.dart';
import 'package:aqar/core/public_features/search/presentation/pages/search_result_screen.dart';
import 'package:aqar/core/public_features/search/presentation/widgets/search_form.dart';
import 'package:aqar/features/properties/presentation/widgets/choose_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;

import '../../../../config/themes/app_colors.dart';

class SearchScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _SearchScreen();
  }
}

class _SearchScreen extends State<SearchScreen> {
  final formState = GlobalKey<FormState>();
  bool status = true;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        leading: Text(""),
        title: Text("إبحث عن عقارك"),
      ),
      body: BlocProvider(create: (_) {
        return di.obj<GetSearchConfigCubit>()..getConfig();
      }, child: BlocBuilder<GetSearchConfigCubit, GetSearchConfigState>(
        builder: (context, state) {
          if (state is GetSearchConfigLoading) {
            return const Center(
                child: CircularProgressIndicator(
              color: AppColors.myBlue,
            ));
          }
          if (state is GetSearchConfigSuccess) {
            return Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: width / 20, vertical: height / 50),
                child: SingleChildScrollView(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedToggleSwitch<bool>.size(
                      indicatorSize: Size.fromWidth(width),
                      current: status,
                      values: const [true, false],
                      style: const ToggleStyle(
                          indicatorColor: AppColors.myGreen,
                          borderColor: Colors.white),
                      customIconBuilder: (context, local, global) =>
                          local.value ? Text("بيع") : Text("إيجار"),
                      onChanged: (value) => setState(() {
                        if (context
                                .read<GetSearchConfigCubit>()
                                .param
                                .publicationId ==
                            1) {
                          context
                              .read<GetSearchConfigCubit>()
                              .param
                              .publicationId = 2;
                        } else {
                          context
                              .read<GetSearchConfigCubit>()
                              .param
                              .publicationId = 1;
                        }
                        status = !status;
                        log("${context.read<GetSearchConfigCubit>().param.publicationId}");
                      }),
                    ),
                    Divider(),
                    sessionText("العنوان"),
                    AddressFormActive(
                        height: height,
                        listWidth: height,
                        listHeight: width,
                        onAddressChange: (value) {
                          setState(() {
                            context
                                .read<GetSearchConfigCubit>()
                                .param
                                .regionId = value.region.id;
                            context.read<GetSearchConfigCubit>().param.townId =
                                value.town.id;
                          });
                        }),
                    Divider(),
                    SearchForm(
                      formState: formState,
                      param: context.read<GetSearchConfigCubit>().param,
                      onChanged: (value) {
                        setState(() {
                          context.read<GetSearchConfigCubit>().param = value;
                        });
                      },
                      width: width / 4,
                    ),
                    Divider(),
                    Center(
                        child: TextButton(
                            style: TextButton.styleFrom(
                                backgroundColor: AppColors.myBlue),
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => SearchResultScreen(
                                          string: context
                                              .read<GetSearchConfigCubit>()
                                              .param
                                              .searchPath())));
                            },
                            child: const Text(
                              "بدء الفلترة",
                              style: TextStyle(color: AppColors.white),
                            ))),
                  ],
                )));
          }
          if (state is GetSearchConfigFailed) {
            return const Center(child: Text("حدث خطأ ما حاول مجددا"));
          }
          return const Center();
        },
      )),
    );
  }

  Widget sessionText(String text) {
    return Text(text);
  }

  Widget ListViewsTypes(List<dynamic> items, List<bool> state, double width,
      BuildContext context, String name, SearchParam param) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) => TypeComponent(
        width: width,
        onPressed: () {
          if (context.read<GetSearchConfigCubit>().colorsOwnerShip[index]) {
            param.typeOwnerId.remove(items[index].id);
          } else {
            param.typeOwnerId.add(items[index].id);
          }
        },
        text: items[index].type,
        state: state[index],
      ),
      itemCount: items.length,
    );
  }
}
