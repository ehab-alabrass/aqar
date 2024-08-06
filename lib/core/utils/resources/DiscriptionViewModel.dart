

class DescriptionViewModel{
  final String? description;

  DescriptionViewModel(this.description);
  factory DescriptionViewModel.newDescription(){
    return DescriptionViewModel("لايوجد وصف");
  }

  DescriptionViewModel copyWith({
    String?description,
}){
    return DescriptionViewModel(description??this.description);
}


}