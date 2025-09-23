import 'package:aqar/features/profile/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel(
      {required super.status,
      required super.errNum,
      required super.msg,
      required super.user});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
        status: json['status'],
        errNum: json['errNum'],
        msg: json['msg'],
        user: User.fromJson(json["User"]));
  }
}
