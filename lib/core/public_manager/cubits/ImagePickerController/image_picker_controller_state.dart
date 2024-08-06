
import 'package:image_picker/image_picker.dart';

class ImagePickerControllerState  {
  final List<XFile?> files;
  ImagePickerControllerState(this.files);

 factory ImagePickerControllerState.newList(){
   return ImagePickerControllerState([null,null,null,null]);
 }

 ImagePickerControllerState copyWith({
    List<XFile?> ?files,
}){
   return ImagePickerControllerState(files??this.files);
 }


}


