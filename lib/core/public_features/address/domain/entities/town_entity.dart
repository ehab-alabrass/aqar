abstract class TownEntity{
  final bool status;
  final String errNum;
  final String msg;
  final List<Town> towns;

  TownEntity({required this.status, required this.errNum, required this.msg, required this.towns});






}

class Town{
  final int id;
  final String name;

  Town({required this.id, required this.name});
  factory Town.fromJson(Map<String,dynamic> json){
    return Town(
        id: json['id'],
        name: json['name']);
  }

}