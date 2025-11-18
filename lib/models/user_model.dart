class UserModel {
  List<User> users;
  UserModel({required this.users});
  
  factory UserModel.fromJson(Map<String, dynamic> json)
  {
    List<User> temp = json['result'].map<User>(
      (user){
        return User(
          name: user['name'],
          email: user['email'],
          password: user['password']
        );
      }
    ); //.tolist()
  }
}

class User {
  final String name;
  final String email;
  final String password;

  User({required this.name, required this.email, required this.password});
}