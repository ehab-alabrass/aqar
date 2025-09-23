import 'dart:developer';

import 'package:aqar/core/config/themes/app_colors.dart';
import 'package:aqar/features/properties/data/data_sources/remote/property_remote_data_source.dart';
import 'package:aqar/features/properties/data/repository/property_repository_impl.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:aqar/features/properties/domian/repositories/property_repository.dart';
import 'package:aqar/features/properties/domian/usecases/get_properties_sell_use_case.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/properties_for_sell/properties_for_sell_cubit.dart';
import 'package:aqar/features/properties/presentation/pages/property_details_screen.dart';
import 'package:aqar/features/properties/presentation/pages/property_details_screen2.dart';
import 'package:aqar/features/properties/presentation/widgets/property_component.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PropertiesForSaleList extends StatefulWidget {
  final double width;
  final double height;

  const PropertiesForSaleList(
      {super.key, required this.width, required this.height});

  @override
  State<StatefulWidget> createState() {
    return _PropertiesForSaleList();
  }
}

class _PropertiesForSaleList extends State<PropertiesForSaleList> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (ctx) => PropertiesForSellCubit(
            getPropertiesSellUseCase: GetPropertiesSellUseCase(
                propertyRepository: PropertyRepositoryImpl(
                    propertyRemoteDataSource:
                        PropertyRemoteDataSourceWithDio(dio: Dio()))))
          ..getProperties(),
        child: BlocBuilder<PropertiesForSellCubit, PropertiesForSellState>(
          builder: (context, state) {
            if (state is PropertiesForSellLoading) {
              return const Center(
                  child: CircularProgressIndicator(
                color: AppColors.myGreen,
              ));
            }
            if (state is PropertiesForSellSuccess) {
              log("${state.propertyEntity.data}");
              return RefreshIndicator(
                  onRefresh: () async {
                    context.read<PropertiesForSellCubit>().getProperties();
                  },
                  child: Container(
                    padding: EdgeInsets.all(widget.width / 30),
                    height: widget.height / 2,
                    child: listOfProperty(context, state.propertyEntity),
                  ));
            }
            if (state is PropertiesForSellFailed) {
              return Text(state.message);
            }
            return Center();
          },
        ));
  }

  Widget listOfProperty(BuildContext context, PropertyEntity list) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        if (index >= list.data.length) {
          return Center(
              child: (context.read<PropertiesForSellCubit>().nextPage != null)
                  ? Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      (context.read<PropertiesForSellCubit>().pageNumber != 1)
                          ? IconButton(
                              onPressed: () {
                                context
                                    .read<PropertiesForSellCubit>()
                                    .pageNumber--;
                                context
                                    .read<PropertiesForSellCubit>()
                                    .getProperties();
                              },
                              icon: Icon(Icons.arrow_circle_right_outlined),
                            )
                          : Center(),
                      IconButton(
                        onPressed: () {
                          context.read<PropertiesForSellCubit>().pageNumber++;
                          context
                              .read<PropertiesForSellCubit>()
                              .getProperties();
                        },
                        icon: Icon(Icons.arrow_circle_left_outlined),
                      ),
                    ])
                  : (context.read<PropertiesForSellCubit>().prevPage != null)
                      ? Center(
                          child: IconButton(
                            onPressed: () {
                              context
                                  .read<PropertiesForSellCubit>()
                                  .pageNumber--;
                              context
                                  .read<PropertiesForSellCubit>()
                                  .getProperties();
                            },
                            icon: Icon(Icons.arrow_circle_right_outlined),
                          ),
                        )
                      : Center());
        }
        return PropertyComponent(
          image: list.data[index].propertyImages[0].url,
          width: widget.width * 2,
          height: widget.height / 6,
          onTop: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        PropertyDetailsScreen2(item: list.data[index])));
          },
          widget: const Center(),
          price: list.data[index].price.toString(),
          borderRadiusValue: widget.width / 50,
          property: list.data[index],
        );
      },
      itemCount: list.data.length + 1,
    );
  }
}
