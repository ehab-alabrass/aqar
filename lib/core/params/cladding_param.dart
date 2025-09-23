class CladdingParam {
  int? pledge_type_id;
  int? type_owner_id;
  int? category_real_estate_type_id;
  int? regionId;
  int? governorateId;
  int? townId;
  Position? position;
  String? description;

  CladdingParam(
      this.pledge_type_id,
      this.type_owner_id,
      this.category_real_estate_type_id,
      this.regionId,
      this.governorateId,
      this.townId,
      this.position,
      this.description);

  factory CladdingParam.newRequest() {
    return CladdingParam(
        null, null, null, null, null, null, null, "لا يوجد وصف");
  }

  void setGov(int id) {
    governorateId = id;
  }

  void setReg(int id) {
    regionId = id;
  }

  void setTown(int id) {
    townId = id;
  }

  Map<String, dynamic> toJson() {
    return {
      'pledge_type_id': pledge_type_id,
      'type_owner_id': type_owner_id,
      'category_real_estate_type_id': category_real_estate_type_id,
      'position': ' "{\\"latitude\\": 40.7128, \\"longitude\\": -74.0060}"',
      'governorate_id': governorateId,
      'region_id': regionId,
      'town_id': townId,
      'description': description
    };
  }

  CladdingParam copyWith({
    int? pledge_type_id,
    int? type_owner_id,
    int? category_real_estate_type_id,
    int? regionId,
    int? governorateId,
    int? townId,
    Position? position,
    String? description,
  }) {
    return CladdingParam(
        pledge_type_id ?? this.pledge_type_id,
        type_owner_id ?? this.type_owner_id,
        category_real_estate_type_id ?? this.category_real_estate_type_id,
        regionId ?? this.regionId,
        governorateId ?? this.governorateId,
        townId ?? this.townId,
        position ?? this.position,
        description ?? this.description);
  }
}

class Position {
  double latitude;
  double longitude;

  Position({
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {"latitude\"": latitude, "longitude\"": longitude};
  }
}
