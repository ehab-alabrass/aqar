

import 'package:aqar/core/utils/image_picker_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';


import 'image_picker_controller_state.dart';

class ImagePickerControllerCubit extends Cubit<ImagePickerControllerState> {
  List<XFile?> files = [null,null,null,null];
  final ImagePickerUtils imagePickerUtils;
  ImagePickerControllerCubit(this.imagePickerUtils) : super(ImagePickerControllerState.newList());

  Future<void> addImage(index)async{
    XFile ? file = await imagePickerUtils.galleryImagePicker();
    files[index] = file;
    emit(state.copyWith(files: files));
    print(  state.files );
  }

  Future<void> deleteImage(index)async{

    files[index] = null;
    emit(state.copyWith(files: files));
    print(  state.files );
  }

}
