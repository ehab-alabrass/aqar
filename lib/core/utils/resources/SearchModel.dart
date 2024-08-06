class SearchModel{
   final  double? maxPrice;
 final double? minPrice;
 final double? minArea;
 final double? maxArea;
 final int? publicationId;
 final int? governorateId;
 final int? regionId;
 final int? townId;
 SearchModel(this.maxPrice, this.minPrice, this.minArea, this.maxArea, this.publicationId, this.governorateId, this.regionId, this.townId);
factory SearchModel.newModel(){
  return SearchModel(null,null,null,null,null,null,null,null);
}
SearchModel copyWith({
    double? maxPrice,
   double? minPrice,
   double? minArea,
   double? maxArea,
   int? publicationId,
   int? governorateId,
   int? regionId,
   int? townId,
}){
  return SearchModel(
      maxPrice??this.maxPrice,
      minPrice??this.minPrice,
      minArea??this.minArea,
      maxArea??this.maxArea,
      publicationId??this.publicationId,
      governorateId??this.governorateId,
      regionId??this.regionId,
      townId??this.townId);
}

}