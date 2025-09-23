class UserEntity {
  bool status;
  String errNum;
  String msg;
  User user;

  UserEntity({
    required this.status,
    required this.errNum,
    required this.msg,
    required this.user,
  });
}

class User {
  int id;
  String firstName;
  String fatherName;
  String lastName;
  String birthDate;
  String phone;
  String email;
  ImageProfile imageProfile;
  List<Address> address;
  List<Role> role;
  List<dynamic> permissions;
  String? token;

  User({
    required this.id,
    required this.firstName,
    required this.fatherName,
    required this.lastName,
    required this.birthDate,
    required this.phone,
    required this.email,
    required this.imageProfile,
    required this.address,
    required this.role,
    required this.permissions,
    required this.token,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    List<Address> addss = json['address'].map<Address>((item) {
      return Address.fromJson(item);
    }).toList();
    List<Role> rolss = json['role'].map<Role>((item) {
      return Role.fromJson(item);
    }).toList();
    return User(
        id: json['id'],
        firstName: json['first_name'],
        fatherName: json['father_name'],
        lastName: json['last_name'],
        birthDate: json['birth_date'],
        phone: json['phone'],
        email: json['email'],
        imageProfile: ImageProfile.fromJson(json['image_profile']),
        address: addss,
        role: rolss,
        permissions: json['permissions'],
        token: json['token']);
  }
}

class Address {
  String type;
  Value value;

  Address({
    required this.type,
    required this.value,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(type: json['type'], value: Value.fromJson(json['value']));
  }
}

class Value {
  int id;
  String name;

  Value({
    required this.id,
    required this.name,
  });

  factory Value.fromJson(Map<String, dynamic> json) {
    return Value(id: json['id'], name: json['name']);
  }
}

class Role {
  int id;
  String name;

  Role({
    required this.id,
    required this.name,
  });

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(id: json['id'], name: json['name']);
  }
}

class ImageProfile {
  int id;
  String url;

  ImageProfile({
    required this.id,
    required this.url,
  });

  factory ImageProfile.fromJson(Map<String, dynamic> json) {
    return ImageProfile(id: json['id'], url: json['url']);
  }
}
