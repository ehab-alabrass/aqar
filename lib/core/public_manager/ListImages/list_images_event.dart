import 'package:equatable/equatable.dart';


class ListImagesEvent extends Equatable {
  const ListImagesEvent();

  @override

  List<Object?> get props => [];



}


class CameraCapture extends ListImagesEvent{


}

class GalleryImagePicker extends ListImagesEvent{

}

class DeleteImage extends ListImagesEvent{

}