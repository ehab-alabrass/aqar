import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

class PhotosParam {
  final List<XFile?> photos;

  PhotosParam({required this.photos});

  Future<List<MultipartFile>> photosMultipart() async {
    List<MultipartFile> osList = [];

    for (int i = 0; i < photos.length; i++) {
      if (photos[i] != null) {
        MultipartFile item = await MultipartFile.fromFile(
            photos[i]!.path, filename: photos[i]!.name);
        osList.add(item);
      }
    }
    return osList;
  }
}