
abstract class GovernorateEntity{
  final bool status;
  final String errNum;
  final String msg;
  final List<Governorate> governorates;

  GovernorateEntity( {required this.governorates,required this.status, required this.errNum, required this.msg});





}

class Governorate{
  final int id;
  final String name;

  Governorate({required this.id, required this.name});
  factory Governorate.fromJson(Map<String,dynamic> json){
    return Governorate(
        id: json['id'],
        name: json['name']);
  }

}