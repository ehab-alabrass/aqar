import 'dart:developer';

import 'package:aqar/features/projects/data/data_sources/remote/project_remote_data_source.dart';
import 'package:aqar/features/projects/data/repositories/project_repository_impl.dart';
import 'package:aqar/features/projects/domain/entities/project_entity.dart';
import 'package:aqar/features/projects/domain/usecases/get_projects_use_case.dart';
import 'package:aqar/features/projects/presentation/manager/cubits/get_projects/get_projects_cubit.dart';
import 'package:aqar/features/projects/presentation/pages/towers_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;

import '../../../../core/config/themes/app_colors.dart';

class ProjectsHomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(
          title: Text("المشاريع السكنية"),
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: width / 20),
            child: BlocProvider(
              create: (ctx) {
                return GetProjectsCubit(
                    getProjectsUseCase: GetProjectsUseCase(
                        projectRepository: ProjectRepositoryImpl(
                            projectRemoteDataSource:
                                ProjectRemoteDataSourceWithDio(dio: Dio()))))
                  ..getProjects();
              },
              child: BlocConsumer<GetProjectsCubit, GetProjectsState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    if (state is GetProjectsSuccess) {
                      return RefreshIndicator(
                          onRefresh: () async {
                            context.read<GetProjectsCubit>().getProjects();
                          },
                          child: listOfItem(
                              projects: state.entity.data!,
                              mainContainerWidth: width / 2.2,
                              mainContainerHeight: height / 4,
                              context: context));
                    }
                    if (state is GetProjectsEmpty) {
                      return Center(
                        child: Text(state.message),
                      );
                    }
                    if (state is GetProjectsFailed) {
                      return const Center(
                        child: Text("حدث خطأ ما يرجى إعادة المحاولة"),
                      );
                    }
                    if (state is GetProjectsLoading) {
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
    required List<Project> projects,
    required double mainContainerWidth,
    required double mainContainerHeight,
    required BuildContext context,
  }) {
    return GridView.builder(
        itemCount: projects.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemBuilder: (BuildContext context, index) => oneProject(
            project: projects[index],
            mainContainerWidth: mainContainerWidth,
            mainContainerHeight: mainContainerHeight,
            context: context));
  }

  Widget oneProject({
    required Project project,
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
                project.name!,
                style: TextStyle(),
              ),
            ),
            InkWell(
                onTap: () {
                  log(project.id.toString());
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => TowersScreen(
                                projectId: project.id!,
                              )));
                },
                child: Container(
                  alignment: Alignment.center,
                  width: mainContainerWidth,
                  height: mainContainerHeight - mainContainerHeight / 3.5,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: project.photo!.isNotEmpty
                              ? NetworkImage(project.photo![0].url!)
                              : AssetImage("assets/images/failimageLoad.PNG"),
                          fit: BoxFit.fill)),
                )),
          ],
        ));
  }
}
/* BlocProvider(
          create: (context) {
            return GetProjectsCubit(
                getProjectsUseCase: GetProjectsUseCase(
                    projectRepository: ProjectRepositoryImpl(
                        projectRemoteDataSource:
                            ProjectRemoteDataSourceWithDio(dio: Dio()))));
          },
          child: BlocBuilder(builder: (context, state) {
            if (state is GetProjectsSuccess) {
              return GridView.builder(
                  itemCount: state.entity.data!.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2),
                  itemBuilder: (context, index) => oneProject(
                      imageUrl: state.entity.data![index].photo![0].url!));
            }
            if (state is GetProjectsEmpty) {
              return Center(
                child: Text(state.message),
              );
            }
            if (state is GetProjectsFailed) {
              return const Center(
                child: Text("حدث خطأ ما يرجى إعادة المحاولة"),
              );
            }
            return const Center();
          }),
        )*/
