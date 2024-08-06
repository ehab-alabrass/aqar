


import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

class ListImagesState extends Equatable{
  final XFile? file;





  const ListImagesState(
      this.file
      );
  factory ListImagesState.newImage(){
    return const ListImagesState(null);
  }

//   ListImagesState copyWith({
//     XFile?file,
//     List<XFile>? files,
// }){
//     return ListImagesState(file??this.file, files??this.files);
// }


  @override

  List<Object?> get props => [file];


}


