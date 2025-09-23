import 'dart:developer';

import 'package:aqar/features/projects/domain/entities/floor_entity.dart';
import 'package:aqar/features/projects/presentation/pages/propertis_for_project_screen.dart';
import 'package:aqar/features/projects/presentation/widgets/tower_details.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/config/themes/app_colors.dart';
import '../../../../core/utils/constatnts/app_constants.dart';
import '../../data/data_sources/remote/project_remote_data_source.dart';
import '../../data/repositories/project_repository_impl.dart';
import '../../domain/usecases/get_floors_use_case.dart';
import '../manager/cubits/get_floors/get_floors_cubit.dart';

class FloorsScreen extends StatelessWidget {
  final int towerId;

  const FloorsScreen({super.key, required this.towerId});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(
          title: Text(" تفاصيل البرج "),
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: width / 20),
            child: BlocProvider(
              create: (ctx) {
                return GetFloorsCubit(
                    getFloorsUseCase: GetFloorsUseCase(
                        projectRepository: ProjectRepositoryImpl(
                            projectRemoteDataSource:
                                ProjectRemoteDataSourceWithDio(dio: Dio()))))
                  ..getFloors(towerId);
              },
              child: BlocConsumer<GetFloorsCubit, GetFloorsState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    if (state is GetFloorsSuccess) {
                      return RefreshIndicator(
                          onRefresh: () async {
                            context.read<GetFloorsCubit>().getFloors(towerId);
                          },
                          child: Column(children: [
                            TowerDetails(
                                width: width,
                                height: height / 3,
                                data: state.entity.data!),
                            const Text("الطوابق"),
                            Container(
                                height: height / 2,
                                child: listOfItem(
                                  floors: state.entity.data!.floors!,
                                  mainContainerWidth: width / 2.2,
                                  mainContainerHeight: height / 8,
                                ))
                          ]));
                    }
                    if (state is GetFloorsEmpty) {
                      return Center(
                        child: Text(state.message),
                      );
                    }
                    if (state is GetFloorsFailed) {
                      return const Center(
                        child: Text("حدث خطأ ما يرجى إعادة المحاولة"),
                      );
                    }
                    if (state is GetFloorsLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          backgroundColor: AppColors.myBlue,
                        ),
                      );
                    }
                    return const Center();
                  }),
            )));
  }

  Widget listOfItem({
    required List<Floor> floors,
    required double mainContainerWidth,
    required double mainContainerHeight,
  }) {
    return GridView.builder(
        itemCount: floors.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemBuilder: (BuildContext context, index) => oneProject(
            floor: floors[index],
            mainContainerWidth: mainContainerWidth,
            mainContainerHeight: mainContainerHeight,
            context: context));
  }

  Widget oneProject({
    required Floor floor,
    required double mainContainerWidth,
    required double mainContainerHeight,
    required BuildContext context,
  }) {
    return Padding(
        padding: EdgeInsets.symmetric(
            horizontal: mainContainerWidth / 20,
            vertical: mainContainerHeight / 100),
        child: InkWell(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => PropertiesForProjectScreen(
                        tower_id: towerId, floor_number: floor.floorNumber!)));
          },
          child: Card(
              child: Container(
            alignment: Alignment.center,
            width: mainContainerWidth,
            height: mainContainerHeight,
            child: Column(
              children: [
                Text("رقم الطابق : ${floor.floorNumber}"),
                Text("عدد الشقق : ${floor.numberOfFlat}"),
                Container(
                  alignment: Alignment.center,
                  width: mainContainerWidth / 2,
                  height: mainContainerHeight / 2,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage("assets/images/floor.png"))),
                ),
              ],
            ),
          )),
        ));
  }
}
