import 'dart:developer';

import 'package:aqar/core/utils/constatnts/app_constants.dart';
import 'package:aqar/features/projects/data/data_sources/remote/project_remote_data_source.dart';
import 'package:aqar/features/projects/data/repositories/project_repository_impl.dart';

import 'package:aqar/features/projects/domain/usecases/get_towers_use_case.dart';
import 'package:aqar/features/projects/presentation/pages/floors_screen.dart';
import 'package:aqar/features/projects/presentation/widgets/project_details.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;

import '../../../../core/config/themes/app_colors.dart';
import '../../domain/entities/towers_entity.dart';
import '../manager/cubits/get_towers/get_towers_cubit.dart';

class TowersScreen extends StatelessWidget {
  final int projectId;

  const TowersScreen({super.key, required this.projectId});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(
          title: Text(" أبراج المشروع"),
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: width / 20),
            child: BlocProvider(
              create: (ctx) {
                return GetTowersCubit(
                    getTowersUseCase: GetTowersUseCase(
                        projectRepository: ProjectRepositoryImpl(
                            projectRemoteDataSource:
                                ProjectRemoteDataSourceWithDio(dio: Dio()))))
                  ..getTowers(projectId);
              },
              child: BlocConsumer<GetTowersCubit, GetTowersState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    if (state is GetTowersSuccess) {
                      return RefreshIndicator(
                          onRefresh: () async {
                            context.read<GetTowersCubit>().getTowers(projectId);
                          },
                          child: Column(children: [
                            ProjectDetails(
                                width: width,
                                height: height / 3,
                                data: state.entity.data!),
                            const Text(AppConstants.towersString),
                            Container(
                                height: height / 2,
                                child: listOfItem(
                                  towers: state.entity.data!.towers!,
                                  mainContainerWidth: width / 2.2,
                                  mainContainerHeight: height / 4,
                                ))
                          ]));
                    }
                    if (state is GetTowersEmpty) {
                      return Center(
                        child: Text(state.message),
                      );
                    }
                    if (state is GetTowersFailed) {
                      return const Center(
                        child: Text("حدث خطأ ما يرجى إعادة المحاولة"),
                      );
                    }
                    if (state is GetTowersLoading) {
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
    required List<Tower> towers,
    required double mainContainerWidth,
    required double mainContainerHeight,
  }) {
    return GridView.builder(
        itemCount: towers.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemBuilder: (BuildContext context, index) => oneProject(
            tower: towers[index],
            mainContainerWidth: mainContainerWidth,
            mainContainerHeight: mainContainerHeight,
            context: context));
  }

  Widget oneProject({
    required Tower tower,
    required double mainContainerWidth,
    required double mainContainerHeight,
    required BuildContext context,
  }) {
    return Padding(
        padding: EdgeInsets.symmetric(
            horizontal: mainContainerWidth / 20,
            vertical: mainContainerHeight / 100),
        child: Stack(
          children: [
            Container(
              alignment: Alignment.bottomCenter,
              width: mainContainerWidth,
              height: mainContainerHeight,
              color: AppColors.myGray2,
              child: Text(
                tower.name!,
                style: TextStyle(),
              ),
            ),
            InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              FloorsScreen(towerId: tower.id!)));
                  log(tower.id.toString());
                },
                child: Container(
                  alignment: Alignment.center,
                  width: mainContainerWidth,
                  height: mainContainerHeight - mainContainerHeight / 3.5,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: tower.photos!.isNotEmpty
                              ? NetworkImage(tower.photos![0].url!)
                              : AssetImage("assets/images/failimageLoad.PNG"),
                          fit: BoxFit.fill)),
                )),
          ],
        ));
  }
}
/* BlocProvider(
          create: (context) {
            return GetTowersCubit(
                getTowersUseCase: GetTowersUseCase(
                    projectRepository: ProjectRepositoryImpl(
                        projectRemoteDataSource:
                            ProjectRemoteDataSourceWithDio(dio: Dio()))));
          },
          child: BlocBuilder(builder: (context, state) {
            if (state is GetTowersSuccess) {
              return GridView.builder(
                  itemCount: state.entity.data!.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2),
                  itemBuilder: (context, index) => oneProject(
                      imageUrl: state.entity.data![index].photo![0].url!));
            }
            if (state is GetTowersEmpty) {
              return Center(
                child: Text(state.message),
              );
            }
            if (state is GetTowersFailed) {
              return const Center(
                child: Text("حدث خطأ ما يرجى إعادة المحاولة"),
              );
            }
            return const Center();
          }),
        )*/
