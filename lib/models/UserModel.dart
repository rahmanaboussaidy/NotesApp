import 'package:objectbox/objectbox.dart';

@Entity()
class UserModel {
  @Id()
  int id = 0;
  String username;
  String password;

  UserModel({
    required this.username,
    required this.password,
  });

}