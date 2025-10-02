import 'package:notesapp/models/UserModel.dart';
import 'package:notesapp/services/objectbox.g.dart';
import 'package:objectbox/objectbox.dart';

class AuthService {
  final Store store;
  final Box<UserModel> _userBox;

  AuthService(this.store) : _userBox = store.box<UserModel>();

  UserModel? findUserByUsername(String username) {

    final query = _userBox.query(UserModel.username.equals(username)).build();
    final user = query.findFirst();
    query.close(); 
    return user;
  }

  Future<bool> registerUser(String username, String password) async {
    if (findUserByUsername(username) != null) {
      return false;
    }

    
    final newUser = UserModel(
      username: username,
      password: password,
    );

    
    _userBox.put(newUser);
    return true; 
  }


  Future<UserModel?> loginUser(String username, String password) async {
   
    final user = findUserByUsername(username);

    if (user != null && user.password == password) {
      return user; 
    }

    return null; 
  }
}
