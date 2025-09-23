import 'package:aqar/features/lujain/presentaition_layer/screenes/services/practitioners.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_conditional_rendering/conditional.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../profile/presentation/pages/login_screen.dart';
import '../../../Bussnies_logic_layer/services/cubit.dart';
import '../../../Bussnies_logic_layer/services/states.dart';
import '../../../constants/colors.dart';
import '../../../responsive_ui/ui_component/info_widget.dart';
import '../../component/addServiceDialog.dart';
import '../../component/defult_container_gridView.dart';
import '../../component/my_scaffold.dart';
import '../../component/my_text_form_field.dart';
import '../../component/navigat-to.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;

class AllServices extends StatefulWidget {
  const AllServices({key});

  @override
  State<AllServices> createState() => _AllServicesState();
}

class _AllServicesState extends State<AllServices> {
  var searchcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(alignment: Alignment.topRight, child: Text("الخدمات")),
        leading: addServiceIcon(context),
      ),
      body: body(context),
    );
  }

  Widget addServiceIcon(BuildContext context) {
    return InfoWidget(
      builder: (context, deviceinfo) {
        return IconButton(
          icon: Icon(Icons.add_shopping_cart, color: AppColors.myBlue),
          onPressed: () {
            if (di.obj<SharedPreferences>().getString('token') == null) {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => LoginScreen(null)));
            } else {
              addServiceDialog(context, 0, "", "");
            }
          },
        );
      },
    );
  }

  Widget body(BuildContext context) {
    return InfoWidget(
      builder: (context, deviceinfo) {
        return SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: BlocProvider(
            create: (BuildContext context) => ServiceCubit()..getallServices(),
            child: BlocConsumer<ServiceCubit, ServiceState>(
                listener: (context, state) {},
                builder: (context, state) {
                  var cubit = ServiceCubit.get(context);
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyTextFormField(
                        validator: () {},
                        hintText: "بحث",
                        prefixIcon: cubit.isSearching != true
                            ? IconButton(
                                onPressed: () {}, icon: Icon(Icons.search))
                            : IconButton(
                                onPressed: () {
                                  cubit.stopSearching();
                                  searchcontroller.clear();
                                },
                                icon: Icon(Icons.clear)),
                        KeyboardType: TextInputType.name,
                        controller: searchcontroller,
                        onchange: (value) {
                          cubit.isSearching = true;
                          setState(() {
                            searchcontroller.addListener(() {
                              cubit.searchOfCategories(value);
                            });
                          });
                        },
                      ),
                      Conditional.single(
                        context: context,
                        conditionBuilder: (BuildContext context) =>
                            cubit.isSearching == false,
                        widgetBuilder: (BuildContext context) {
                          return Conditional.single(
                            context: context,
                            conditionBuilder: (BuildContext context) =>
                                cubit.serviceModel != null,
                            widgetBuilder: (BuildContext context) {
                              return SizedBox(
                                width: deviceinfo.screenWidth,
                                height: deviceinfo.screenHeight! / 1.3,
                                child: RefreshIndicator(
                                  onRefresh: () => cubit.refreshList(),
                                  child: GridView.count(
                                    crossAxisCount: 2,
                                    children: List.generate(
                                      cubit.serviceModel!.categories.length,
                                      (index) => Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: DefultContainerGridViewList(
                                          icon: Icon(Icons.add_shopping_cart),
                                          image: cubit.serviceModel!
                                              .categories[index].icon,
                                          onPressed_onimage: () {
                                            cubit.setServiceName(index);
                                            navigateTo(
                                                context,
                                                Practitioners(
                                                  cubit: cubit,
                                                  index: index,
                                                  categoryId: cubit
                                                      .serviceModel!
                                                      .categories[index]
                                                      .id,
                                                ));
                                            print("index${index}");
                                          },
                                          text: cubit.serviceModel!
                                              .categories[index].name,
                                          onPressed_onIcon: () {},
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                            fallbackBuilder: (BuildContext context) {
                              return SizedBox(
                                  width: deviceinfo.screenWidth,
                                  height: deviceinfo.screenHeight! / 1.3,
                                  child: Center(
                                      child: CircularProgressIndicator(
                                    color: AppColors.myGreen,
                                  )));
                            },
                          );
                        },
                        fallbackBuilder: (BuildContext context) {
                          return Conditional.single(
                            context: context,
                            conditionBuilder: (BuildContext context) =>
                                cubit.test1 != null,
                            widgetBuilder: (BuildContext context) {
                              return SizedBox(
                                width: deviceinfo.screenWidth,
                                height: deviceinfo.screenHeight! / 1.3,
                                child: GridView.count(
                                  crossAxisCount: 2,
                                  children: List.generate(
                                    cubit.test1.length,
                                    (index) => Padding(
                                      padding: const EdgeInsets.all(10.0),
                                      child: DefultContainerGridViewList(
                                        icon: Icon(Icons.add_shopping_cart),
                                        image: cubit.testicon[index],
                                        onPressed_onimage: () {
                                          print(index);
                                        },
                                        text: cubit.test1[index],
                                        onPressed_onIcon: () {},
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                            fallbackBuilder: (BuildContext context) {
                              return SizedBox(
                                  width: deviceinfo.screenWidth,
                                  height: deviceinfo.screenHeight! / 1.3,
                                  child: Center(
                                      child: Text(
                                    "No Result",
                                    style: TextStyle(
                                        color: AppColors.myGreen,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  )));
                            },
                          );
                        },
                      ),
                    ],
                  );
                }),
          ),
        );
      },
    );
  }
}
