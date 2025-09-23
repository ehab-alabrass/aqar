import 'package:aqar/features/lujain/constants/colors.dart';
import 'package:aqar/features/lujain/responsive_ui/ui_component/info_widget.dart';
import 'package:aqar/features/profile/presentation/pages/profile_detailes.dart';
import 'package:aqar/features/services/presentation/pages/add_service_provider_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../component/navigat-to.dart';
import '../myOrders/orderCategories.dart';
import '../myProperty/catrgories.dart';
import '../myServices/categories.dart';
import '../setting/settings.dart';

GlobalKey<FormState> drawerKey = GlobalKey();

class MainDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InfoWidget(
      builder: (context, deviceInfo) {
        return Form(
          key: drawerKey,
          child: Drawer(
              child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            color: AppColors.myBlue,
            child: Center(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Container(
                        width: deviceInfo.screenWidth! / 3,
                        height: deviceInfo.screenHeight! / 5,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          // image:AssetImage(assets/images/profile.png),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Image.asset(
                            "assets/images/profile.png",
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: deviceInfo.screenWidth! / 1.5,
                      height: deviceInfo.screenHeight! / 250,
                      color: Colors.white,
                    ),
                    ListTile(
                      // leading: Icon(
                      //   Icons.add,
                      // ),
                      title: const Center(
                        child: Text(
                          'الحساب',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      onTap: () {
                        navigateTo(context, const ProfileDetails());
                      },
                    ),
                    ListTile(
                      // leading: Icon(
                      //   Icons.add,
                      // ),
                      title: Center(
                        child: Text(
                          'طلباتي',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      onTap: () {
                        navigateTo(context, OrdersCategories());
                      },
                    ),
                    ListTile(
                      // leading: Icon(
                      //   Icons.add,
                      // ),
                      title: Center(
                        child: Text(
                          'عقاراتي',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      onTap: () {
                        navigateTo(
                            context, PropertyOrdersCategoriesInMyProperty());
                      },
                    ),
                    ListTile(
                      // leading: Icon(
                      //   Icons.add,
                      // ),
                      title: Center(
                        child: Text(
                          'خدماتي',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      onTap: () {
                        navigateTo(context, MyServicesCategories());
                      },
                    ),
                    // ListTile(
                    //   // leading: Icon(
                    //   //   Icons.add,
                    //   // ),
                    //   title: Center(
                    //     child: Text(
                    //       'صفحة طلبات الشراء الخاصة',
                    //       style: TextStyle(
                    //         fontSize: 18,
                    //         color: Colors.white
                    //       ),
                    //     ),
                    //   ),
                    //   onTap: () {
                    //     navigateTo(context, SpecialPurchaseRequests());
                    //   },
                    // ),
                    ListTile(
                      // leading: Icon(
                      //   Icons.add,
                      // ),
                      title: Center(
                        child: Text(
                          'اضافة مقدم خدمة',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const AddServiceProviderScreen(
                                        categoryID: null)));
                        // navigateTo(context, AddScreen());
                      },
                    ),
                    ListTile(
                      // leading: Icon(
                      //   Icons.add,
                      // ),
                      title: Center(
                        child: Text(
                          'اضافة طلب إكساء',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      onTap: () {
                        // navigateTo(context, AddScreen());
                      },
                    ),
                    // ListTile(
                    //   // leading: Icon(
                    //   //   Icons.add,
                    //   // ),
                    //   title: Center(
                    //     child: Text(
                    //       'المفضلة',
                    //       style: TextStyle(
                    //         fontSize: 18,
                    //         color: Colors.white
                    //       ),
                    //     ),
                    //   ),
                    //   onTap: () {
                    //     navigateTo(context, Favorites());
                    //   },
                    // ),
                    ListTile(
                      // leading: Icon(
                      //   Icons.add,
                      // ),
                      title: Center(
                        child: Text(
                          'الإعدادات',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                      onTap: () {
                        navigateTo(context, Settings());
                      },
                    ),
                    SizedBox(
                      height: deviceInfo.screenHeight! / 15,
                    )
                  ],
                ),
              ),
            ),
          )),
        );
      },
    );
  }
}
