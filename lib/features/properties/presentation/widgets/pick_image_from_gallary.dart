import 'dart:io';

import 'package:aqar/core/public_manager/cubits/ImagePickerController/image_picker_controller_cubit.dart';
import 'package:aqar/core/public_manager/cubits/ImagePickerController/image_picker_controller_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PickImageFromGallary extends StatelessWidget{
  final  ImagePickerControllerCubit imagePickerControllerCubit ;
  final double width;
  final double height;
  final VoidCallback onPressedAdd;
  final VoidCallback onPressedDelete;
  final int index;

  ImageProvider image = const AssetImage("assets/images/plus.png");

  PickImageFromGallary({super.key, required this.imagePickerControllerCubit, required this.width, required this.height, required this.onPressedAdd, required this.onPressedDelete, required this.index});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ImagePickerControllerCubit,ImagePickerControllerState>(
        builder: (context,state)=>Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
                onTap: onPressedAdd,
                child:CircleAvatar(
                  radius: width / 5,
                  backgroundImage: state.files[index] == null
                      ? image
                      : FileImage(File(state.files[index]!.path)),
                )),


            state.files[index] == null
                ? SizedBox(
              height: height / 20,
            )
                : TextButton(
                onPressed: onPressedDelete
                ,
                child: const Text("حذف")),



          ],
        ));
  }

}