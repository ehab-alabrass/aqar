import 'package:aqar/core/public_features/search/data/data_sources/remote/search_remote_data_source.dart';
import 'package:aqar/core/public_features/search/data/repositories/search_repository_impl.dart';
import 'package:aqar/core/public_features/search/domian/usecases/search_property_use_case.dart';
import 'package:aqar/core/public_features/search/presentation/manager/cubits/search_on_property/search_on_property_cubit.dart';
import 'package:aqar/features/properties/domian/entities/property_entity.dart';
import 'package:aqar/features/properties/presentation/pages/property_details_screen2.dart';
import 'package:date_format/date_format.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../features/properties/presentation/widgets/property_component.dart';

class SearchResultScreen extends StatelessWidget {
  final String string;

  const SearchResultScreen({super.key, required this.string});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: BlocProvider(
        create: (context) {
          return SearchOnPropertyCubit(
              searchPropertyUseCase: SearchPropertyUseCase(
                  searchRepository: SearchRepositoryImpl(
                      searchRemoteDataSource:
                          SearchRemoteDataSourceWithDio(dio: Dio()))))
            ..search(string);
        },
        child: BlocConsumer<SearchOnPropertyCubit, SearchOnPropertyState>(
          listener: (context, state) {},
          builder: (context, state) {
            if (state is SearchOnPropertyLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            if (state is SearchOnPropertySuccess) {
              return Container(
                  padding: EdgeInsets.all(width / 30),
                  height: height,
                  child: listOfProperty(context, state.entity, width, height));
            }
            if (state is SearchOnPropertySuccessEmpty) {
              return Center(
                child: Text(state.message),
              );
            }
            return const Center();
          },
        ),
      ),
    );
  }

  Widget listOfProperty(
      BuildContext context, PropertyEntity list, double width, double height) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) => PropertyComponent(
        image: list.data[index].propertyImages[0].url,
        width: width * 2,
        height: height / 6,
        onTop: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      PropertyDetailsScreen2(item: list.data[index])));
        },
        widget: const Center(),
        price: list.data[index].price.toString(),
        borderRadiusValue: width / 50,
        property: list.data[index],
      ),
      itemCount: list.data.length,
    );
  }
}
