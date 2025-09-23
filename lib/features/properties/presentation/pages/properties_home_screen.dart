import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/core/public_features/search/presentation/pages/search_screen.dart';
import 'package:aqar/features/properties/presentation/widgets/properties_for_fast_sell_list.dart';
import 'package:aqar/features/properties/presentation/widgets/properties_for_rent_list.dart';
import 'package:aqar/features/properties/presentation/widgets/properties_for_sale_list.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../profile/presentation/pages/login_screen.dart';
import 'add_property_screen.dart';

class PropertiesHomeScreen extends StatefulWidget {
  const PropertiesHomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _PropertiesHomeScreen();
  }
}

class _PropertiesHomeScreen extends State<PropertiesHomeScreen> {
  /////////////////////////////////////////

  bool status = true;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(
          title: const Text('لنبدأ اللإستكشاف'),
          titleTextStyle: TextStyle(
              color: AppColors.myBlue,
              fontWeight: FontWeight.bold,
              fontSize: width / 15),
          leadingWidth: width / 2,
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => SearchScreen()));
              },
              icon: Icon(Icons.filter_alt,
                  color: AppColors.myBlue, size: width / 10),
            ),
            IconButton(
              style: IconButton.styleFrom(backgroundColor: AppColors.myBlue),
              onPressed: () {
                if (di.obj<SharedPreferences>().getString('token') == null) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => LoginScreen(null)));
                } else {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddProperty(),
                      ));
                }
              },
              icon: const Icon(
                Icons.add,
                color: Colors.white,
              ),
            ),
            // IconButton(onPressed: (){}, icon: Icon(Icons.add)),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: width / 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              textWidget("العروض المستعجلة"),
              PropertiesForFastSellList(
                width: width,
                height: height,
              ),

              // PropertiesForFastSaleComponent(
              //   width: width,
              //   height: height,
              //   propertyForFastSaleCubit: fastSaleCubit,
              // ),

              textWidget("العقارات"),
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
                  status = !status;
                }),
              ),
              status
                  ? PropertiesForSaleList(
                      width: width,
                      height: height,
                    )
                  : PropertiesForRentList(
                      width: width,
                      height: height,
                    ),
            ],
          ),
        ));
  }

  Widget textWidget(String text) {
    return Text(
      text,
      style: const TextStyle(color: AppColors.myBlue, fontSize: 20),
    );
  }
}
