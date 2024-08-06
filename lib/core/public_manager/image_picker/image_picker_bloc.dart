import 'dart:developer';

import 'package:aqar/core/utils/image_picker_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'image_picker_event.dart';
import 'image_picker_state.dart';



class ImagePickerBloc extends Bloc<ImagePickerEvent, ImagePickerState> {

  final ImagePickerUtils imagePickerUtils;



  ImagePickerBloc(this.imagePickerUtils) : super( ImagePickerState.newImage()){

    on<CameraCapture>(cameraCapture);
    on<GalleryImagePicker>(galleryImagePicker);
    on<DeleteImage>(deleteImage);
  }
Future<void> cameraCapture(CameraCapture event , Emitter<ImagePickerState> states) async{
    XFile? file = await imagePickerUtils.cameraCapture();
    emit(ImagePickerState(file));
}

Future<void> galleryImagePicker (GalleryImagePicker event , Emitter<ImagePickerState> states)async{
    XFile ? file = await imagePickerUtils.galleryImagePicker();
    emit(ImagePickerState(file));

}

void deleteImage (DeleteImage event ,Emitter<ImagePickerState> states) {
  log('delete event pressed');
    emit(ImagePickerState.newImage());
}


}
