import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/features/properties/data/data_sources/remote/property_remote_data_source.dart';
import 'package:aqar/features/properties/data/repository/property_repository_impl.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:aqar/features/properties/domian/usecases/get_properties_rent_use_case.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/properties_for_rent/properties_for_rent_cubit.dart';
import 'package:aqar/features/properties/presentation/widgets/property_component.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../pages/property_details_screen2.dart';

class PropertiesForRentList extends StatelessWidget {
  final double width;
  final double height;

  const PropertiesForRentList(
      {super.key, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PropertiesForRentCubit(
          getPropertiesRentUseCase: GetPropertiesRentUseCase(
              propertyRepository: PropertyRepositoryImpl(
                  propertyRemoteDataSource:
                      PropertyRemoteDataSourceWithDio(dio: Dio()))))
        ..getProperties(),
      child: BlocConsumer<PropertiesForRentCubit, PropertiesForRentState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is PropertiesForRentLoading) {
            return const Center(
                child: CircularProgressIndicator(
              color: AppColors.myGreen,
            ));
          }
          if (state is PropertiesForRentSuccess) {
            return RefreshIndicator(
                onRefresh: () async {
                  context.read<PropertiesForRentCubit>().getProperties();
                },
                child: Container(
                  padding: EdgeInsets.all(width / 30),
                  height: height / 2,
                  child: listOfProperty(context, state.propertyEntity),
                ));
          }
          if (state is PropertiesForRentFailed) {
            return Text(state.message);
          }
          return Center();
        },
      ),
    );
  }

  Widget listOfProperty(BuildContext context, PropertyEntity list) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        if (index >= list.data.length) {
          return Center(
              child: (context.read<PropertiesForRentCubit>().nextPage != null)
                  ? Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      (context.read<PropertiesForRentCubit>().pageNumber != 1)
                          ? IconButton(
                              onPressed: () {
                                context
                                    .read<PropertiesForRentCubit>()
                                    .pageNumber--;
                                context
                                    .read<PropertiesForRentCubit>()
                                    .getProperties();
                              },
                              icon: Icon(Icons.arrow_circle_right_outlined),
                            )
                          : Center(),
                      IconButton(
                        onPressed: () {
                          context.read<PropertiesForRentCubit>().pageNumber++;

                          context
                              .read<PropertiesForRentCubit>()
                              .getProperties();
                        },
                        icon: Icon(Icons.arrow_circle_left_outlined),
                      ),
                    ])
                  : (context.read<PropertiesForRentCubit>().prevPage != null)
                      ? Center(
                          child: IconButton(
                            onPressed: () {
                              context
                                  .read<PropertiesForRentCubit>()
                                  .pageNumber--;
                              context
                                  .read<PropertiesForRentCubit>()
                                  .getProperties();
                            },
                            icon: Icon(Icons.arrow_circle_right_outlined),
                          ),
                        )
                      : Center());
        }
        return PropertyComponent(
          image: list.data[index].propertyImages[0].url,
          width: width * 2,
          height: height / 6,
          onTop: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => PropertyDetailsScreen2(
                          item: list.data[index],
                        )));
          },
          widget: const Center(),
          price: list.data[index].price.toString(),
          borderRadiusValue: width / 50,
          property: list.data[index],
        );
      },
      itemCount: list.data.length + 1,
    );
  }
}
