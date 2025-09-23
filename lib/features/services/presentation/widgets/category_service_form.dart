import 'package:aqar/core/params/service_provider_param.dart';
import 'package:aqar/features/lujain/Bussnies_logic_layer/services/cubit.dart';
import 'package:aqar/features/lujain/Bussnies_logic_layer/services/states.dart';
import 'package:aqar/features/lujain/data_layer/models/service/getAllCategoryService.dart';

import 'package:aqar/features/services/presentation/widgets/category_service_chooser.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryServiceForm extends StatefulWidget {
  final ServiceProviderParam param;
  final double height;
  final double listWidth;
  final double listHeight;
  final ValueChanged<Category> onCategoryServiceChanged;

  const CategoryServiceForm(
      {super.key,
      required this.height,
      required this.listWidth,
      required this.listHeight,
      required this.onCategoryServiceChanged,
      required this.param});

  @override
  State<StatefulWidget> createState() {
    return _CategoryServiceForm();
  }
}

class _CategoryServiceForm extends State<CategoryServiceForm> {
  late String serviceName;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return ServiceCubit()..getallServices();
      },
      child: BlocConsumer<ServiceCubit, ServiceState>(
        listener: (context, state) {
          if (state is SuccessLoadServicesState) {
            widget.param.category_service_id =
                context.read<ServiceCubit>().serviceModel!.categories.first.id;
            serviceName = context
                .read<ServiceCubit>()
                .serviceModel!
                .categories
                .first
                .name;
          }
        },
        builder: (context, state) {
          if (state is LoadServicesState) {
            return CircularProgressIndicator();
          }
          if (state is SuccessLoadServicesState) {
            return CategoryServiceChoose(
                height: widget.height / 15,
                status: false,
                onPressed: () {
                  _showListDialog(context,
                      alertDialogTitle: "الخدمات",
                      items:
                          context.read<ServiceCubit>().serviceModel!.categories,
                      onItemSelected: (item) {});
                },
                name: serviceName);
          }
          return Center();
        },
      ),
    );
  }

  void _showListDialog(
    BuildContext ctx, {
    required String alertDialogTitle,
    required List<Category> items,
    required ValueChanged<Category> onItemSelected,
  }) {
    final alert = AlertDialog(
        title: Center(child: Text(alertDialogTitle)),
        alignment: Alignment.center,
        content: Container(
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.all(20),
            width: widget.listWidth / 4,
            height: widget.listHeight * 0.5,
            child: ListView.builder(
              itemBuilder: (context, index) => TextButton(
                onPressed: () async {
                  serviceName = items[index].name;
                  onItemSelected(items[index]);
                  widget.onCategoryServiceChanged(items[index]);
                  setState(() {});

                  Navigator.pop(context);
                },
                child: Text(items[index].name),
              ),
              itemCount: items.length,
            )));

    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return alert;
        });
  }
}
