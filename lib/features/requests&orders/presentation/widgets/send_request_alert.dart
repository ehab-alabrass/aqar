import 'package:aqar/core/params/request_param.dart';
import 'package:aqar/features/properties/presentation/manager/cubites/requests/request_cubit.dart';
import 'package:aqar/features/requests&orders/presentation/widgets/send_request_form.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqar/core/config/injections/injections.dart' as di;

import '../../../../core/config/themes/app_colors.dart';
import '../../../properties/domian/entities/property_entity.dart';

class SendRequestAlert extends StatefulWidget {
  final double width;
  final double height;
  final RequestParam param;

  const SendRequestAlert(
      {super.key,
      required this.width,
      required this.height,
      required this.param});

  @override
  State<StatefulWidget> createState() {
    return _SendRequestAlert();
  }
}

class _SendRequestAlert extends State<SendRequestAlert> {
  final formState = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.obj<RequestCubit>()..param = widget.param,
      child: BlocConsumer<RequestCubit, RequestState>(
        listener: (context, state) {
          if (state is RequestSuccess) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("تم إرسال الطلب")));
          }
          if (state is RequestFailed) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return Container(
              width: widget.width,
              height: widget.height,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SendRequestForm(
                        formState: formState,
                        param: context.read<RequestCubit>().param,
                        onChanged: (value) {
                          context.read<RequestCubit>().param = value;
                          setState(() {});
                        }),
                    TextButton(
                        onPressed: () async {
                          bool isValid = formState.currentState!.validate();
                          if (isValid) {
                            await context.read<RequestCubit>().sendRequest();
                            setState(() {});
                            const Duration(seconds: 2);
                            Navigator.pop(context);
                          }
                        },
                        child: (state is RequestLoading)
                            ? CircularProgressIndicator()
                            : Text('إرسال')),
                  ],
                ),
              ));

          TextButton(
            child: (state is RequestLoading)
                ? CircularProgressIndicator()
                : Text(
                    "إرسال الطلب",
                    style: TextStyle(color: Colors.white),
                  ),
            onPressed: () {
              context.read<RequestCubit>().sendRequest();
            },
            style: TextButton.styleFrom(backgroundColor: AppColors.myBlue),
          );
        },
      ),
    );
  }
}
