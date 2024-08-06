import 'dart:developer';
import 'dart:ffi';

import 'package:aqar/core/utils/image_picker_utils.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';



import 'list_images_event.dart';
import 'list_images_state.dart';



class ListImagesBloc extends Bloc<ListImagesEvent, ListImagesState> {

  final ImagePickerUtils imagePickerUtils;





  ListImagesBloc(this.imagePickerUtils) : super( ListImagesState.newImage()){

    on<CameraCapture>(cameraCapture);
    on<GalleryImagePicker>(galleryImagePicker);
    on<DeleteImage>(deleteImage);
  }
  Future<void> cameraCapture(CameraCapture event , Emitter<ListImagesState> states) async{
    XFile? file = await imagePickerUtils.cameraCapture();

    emit(ListImagesState(file));

  }

  Future<void> galleryImagePicker (GalleryImagePicker event , Emitter<ListImagesState> states)async{
    XFile ? file = await imagePickerUtils.galleryImagePicker();

    emit(ListImagesState(file));








  }

  void deleteImage (DeleteImage event ,Emitter<ListImagesState> states) {
    log('delete event pressed');

    emit(ListImagesState.newImage());




  }


  // Future<XFile?> addImage()async{
  //   XFile ?file =  await imagePickerUtils.galleryImagePicker();
  //   emit(ListImagesState(file));
  //
  //   print(state.file);
  //   if(file != null){
  //
  //     return file;
  //   }
  //   return null;
  //
  //
  //
  // }



}
