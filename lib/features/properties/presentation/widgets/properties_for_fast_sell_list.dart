import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/features/properties/data/data_sources/remote/property_remote_data_source.dart';
import 'package:aqar/features/properties/data/repository/property_repository_impl.dart';
import 'package:aqar/features/properties/domian/usecases/get_properties_fast_sell_use_case.dart';
import 'package:aqar/features/properties/domian/usecases/get_properties_rent_use_case.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/properties_for_fast_sell/properties_for_fast_sell_cubit.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/properties_for_rent/properties_for_rent_cubit.dart';
import 'package:aqar/features/properties/presentation/widgets/property_component.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domian/entities/property_entity.dart';
import '../pages/property_details_screen2.dart';

class PropertiesForFastSellList extends StatelessWidget {
  final double width;
  final double height;

  const PropertiesForFastSellList(
      {super.key, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PropertiesForFastSellCubit(
          getPropertiesFastSellUseCase: GetPropertiesFastSellUseCase(
              propertyRepository: PropertyRepositoryImpl(
                  propertyRemoteDataSource:
                      PropertyRemoteDataSourceWithDio(dio: Dio()))))
        ..getProperties(),
      child:
          BlocBuilder<PropertiesForFastSellCubit, PropertiesForFastSellState>(
        builder: (context, state) {
          if (state is PropertiesForFastSellLoading) {
            return const CircularProgressIndicator(
              color: AppColors.myBlue,
            );
          }
          if (state is PropertiesForFastSellSuccess) {
            return RefreshIndicator(
                onRefresh: () async {
                  context.read<PropertiesForFastSellCubit>().getProperties();
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Container(
                    height: height / 4,
                    child: listOfProperty(context, state.propertyEntity),
                  ),
                ));
          }
          if (state is PropertiesForFastSellFailed) {
            return Text(state.message);
          }
          return Center();
        },
      ),
    );
  }

  Widget listOfProperty(BuildContext context, PropertyEntity list) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        if (index >= list.data.length) {
          return Center(
              child: (context.read<PropertiesForFastSellCubit>().nextPage !=
                      null)
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                          IconButton(
                            onPressed: () {
                              context
                                  .read<PropertiesForFastSellCubit>()
                                  .pageNumber++;
                              context
                                  .read<PropertiesForFastSellCubit>()
                                  .getProperties();
                            },
                            icon: Icon(Icons.arrow_circle_left_outlined),
                          ),
                          (context
                                      .read<PropertiesForFastSellCubit>()
                                      .pageNumber !=
                                  1)
                              ? IconButton(
                                  onPressed: () {
                                    context
                                        .read<PropertiesForFastSellCubit>()
                                        .pageNumber--;
                                    context
                                        .read<PropertiesForFastSellCubit>()
                                        .getProperties();
                                  },
                                  icon: Icon(Icons.arrow_circle_right_outlined),
                                )
                              : Center(),
                        ])
                  : (context.read<PropertiesForFastSellCubit>().prevPage !=
                          null)
                      ? Center(
                          child: IconButton(
                            onPressed: () {
                              context
                                  .read<PropertiesForFastSellCubit>()
                                  .pageNumber--;
                              context
                                  .read<PropertiesForFastSellCubit>()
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
          height: height / 5,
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
