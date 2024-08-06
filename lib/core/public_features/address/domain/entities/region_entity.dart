abstract class RegionEntity{
  final bool status;
  final String errNum;
  final String msg;
  final List<Region> regions;

  RegionEntity({required this.status, required this.errNum, required this.msg, required this.regions});





}

class Region{
  final int id;
  final String name;

  Region({required this.id, required this.name});
  factory Region.fromJson(Map<String,dynamic> json){
    return Region(
        id: json['id'],
        name: json['name']);
  }

}