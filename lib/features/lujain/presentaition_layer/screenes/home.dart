import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Bussnies_logic_layer/home/cubit.dart';
import '../../Bussnies_logic_layer/home/states.dart';
import '../../constants/colors.dart';

class Home extends StatelessWidget {
  const Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
//blocprovider !!!!!!!!!!!
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = HomeCubit.get(context);

          return Scaffold(
              extendBody: true,
              bottomNavigationBar: CurvedNavigationBar(
                index: 2,

                backgroundColor: Colors.transparent,
                color: AppColors.myBlue,
                //to be visible or can we put my bluecolor
                buttonBackgroundColor: AppColors.myBlue,
                height: MediaQuery.of(context).size.height * 0.08,
                items: cubit.baritems(context),
                onTap: (index) {
                  cubit.ChangeIndexNavBar(index);
                },
              ),
              body: cubit.list_screens[cubit.curruntindex]);
        },
      ),
    );
  }
}
