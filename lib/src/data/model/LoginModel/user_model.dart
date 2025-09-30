const loginDummyRes = {
  "message": "Login successful",
  "status": true,
  "user": {
    "id": "101",
    "email": "akhand27@gmail.com",
    "mobile": "9876543210",
    "name": "akhand",
  },
  "token": "dummy_token_12345",
};

class UserModel {
  String? message;
  bool? status;
  User? user;
  String? token;

  UserModel({this.message, this.status, this.user, this.token});

  UserModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['token'] = token;
    return data;
  }
}

class User {
  String? id;
  String? email;
  String? mobile;
  String? name;

  User({this.id, this.email, this.mobile, this.name});

  User.fromJson(Map<dynamic, dynamic> json) {
    id = json['id'];
    email = json['email'];
    mobile = json['mobile'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['email'] = email;
    data['mobile'] = mobile;
    data['name'] = name;
    return data;
  }
}
