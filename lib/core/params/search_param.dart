class SearchParam {
  int? publicationId;
  List<int> typeOwnerId;
  String? maxPrice;
  String? minPrice;
  String? minArea;
  String? maxArea;
  String? minRoom;
  String? maxRoom;
  int? townId;
  int? regionId;
  List<int> categoryIds;
  List<int> directions;
  List<int> serviceAndVirtues;
  List<int> claddingLevel;

  SearchParam(
    this.publicationId,
    this.typeOwnerId,
    this.maxPrice,
    this.minPrice,
    this.minArea,
    this.maxArea,
    this.minRoom,
    this.maxRoom,
    this.townId,
    this.regionId,
    this.categoryIds,
    this.directions,
    this.serviceAndVirtues,
    this.claddingLevel,
  );

  factory SearchParam.withDefaults() {
    return SearchParam(
      null,
      // publicationId
      [],
      // typeOwnerId
      "",
      // maxPrice
      "",
      // minPrice
      "",
      // minArea
      "",
      // maxArea
      "",
      // minRoom
      "",
      // maxRoom
      null,
      // townId
      null,
      // regionId
      [],
      // categoryIds
      [],
      // directions
      [],
      // serviceAndVirtues
      [], // claddingLevel
    );
  }

  // copyWith function
  SearchParam copyWith({
    int? publicationId,
    List<int>? typeOwnerId,
    String? maxPrice,
    String? minPrice,
    String? minArea,
    String? maxArea,
    String? minRoom,
    String? maxRoom,
    int? townId,
    int? regionId,
    List<int>? categoryIds,
    List<int>? directions,
    List<int>? serviceAndVirtues,
    List<int>? claddingLevel,
  }) {
    return SearchParam(
      publicationId ?? this.publicationId,
      typeOwnerId ?? this.typeOwnerId,
      maxPrice ?? this.maxPrice,
      minPrice ?? this.minPrice,
      minArea ?? this.minArea,
      maxArea ?? this.maxArea,
      minRoom ?? this.minRoom,
      maxRoom ?? this.maxRoom,
      townId ?? this.townId,
      regionId ?? this.regionId,
      categoryIds ?? this.categoryIds,
      directions ?? this.directions,
      serviceAndVirtues ?? this.serviceAndVirtues,
      claddingLevel ?? this.claddingLevel,
    );
  }

  String searchPath() {
    return "?maxPrice=$maxPrice&minPrice=$minPrice&minArea=$minArea&maxArea=$maxArea&publicationId[]=$publicationId&minNOfRoom=$minRoom&maxNOfRoom=$maxRoom&regionId=$regionId&townId=$townId";
  }
}
