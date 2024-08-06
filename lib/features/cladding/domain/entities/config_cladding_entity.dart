abstract class ConfigCladdingEntity {
  bool status;
  String errNum;
  String msg;
  Data data;

  ConfigCladdingEntity({
    required this.status,
    required this.errNum,
    required this.msg,
    required this.data,
  });

}

class Data {
  List<PledgeType> pledgeType;
  List<OwnershipType> ownershipType;
  List<CladdingLevel> claddingLevel;
  List<CategoryRealEstate> categoryRealEstate;

  Data({
    required this.pledgeType,
    required this.ownershipType,
    required this.claddingLevel,
    required this.categoryRealEstate,
  });

  factory Data.fromJson(Map<String,dynamic> json){
     List<PledgeType> pt = json['pledge_type'].map<PledgeType>((item){
       return PledgeType.fromJson(item);
     }).toList();

     List<CategoryRealEstate> cre = json['CategoryRealEstate'].map<CategoryRealEstate>((item){
       return CategoryRealEstate.fromJson(item);
     }).toList();

     List<OwnershipType> ost = json['ownershipType'].map<OwnershipType>((item){
       return OwnershipType.fromJson(item);
     }).toList();

     List<CladdingLevel> cl = json['claddingLevel'].map<CladdingLevel>((item){
       return CladdingLevel.fromJson(item);
     }).toList();

     return Data(
         pledgeType: pt,
         ownershipType: ost,
         claddingLevel: cl,
         categoryRealEstate: cre);

  }

}

class CategoryRealEstate {
  int id;
  String type;

  CategoryRealEstate({
    required this.id,
    required this.type,
  });

  factory CategoryRealEstate.fromJson(Map<String,dynamic> json){
    return CategoryRealEstate(
        id: json['id'],
        type: json['type'],
    );
  }

}
class OwnershipType{
  int id;
  String type;

  OwnershipType({
    required this.id,
    required this.type,
  });

  factory OwnershipType.fromJson(Map<String,dynamic> json){
    return OwnershipType(
      id: json['id'],
      type: json['type'],
    );
  }
}

class CladdingLevel {
  int id;
  String name;
  String description;


  CladdingLevel({
    required this.id,
    required this.name,
    required this.description,

  });
  factory CladdingLevel.fromJson(Map<String,dynamic> json){
    return CladdingLevel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
    );
  }

}

class Stage{
  int id;
  String name;
  String description;
  Stage({
    required this.id,
    required this.name,
    required this.description
});
  factory Stage.fromJson(Map<String,dynamic> json){
    return Stage(
      id: json['id'],
      name: json['name'],
      description: json['description'],
    );
  }

}

class PledgeType{
  int id;
  String name;
  String description;
  List<Stage> stage;

  PledgeType({
    required this.id,
    required this.name,
    required this.description,
    required this.stage,
  });


  factory PledgeType.fromJson(Map<String,dynamic> json){
    final List<Stage> stages = json['stage'].map<Stage>((item){
      return Stage.fromJson(item);
    }).toList();
    return PledgeType(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      stage:stages
    );
  }
}