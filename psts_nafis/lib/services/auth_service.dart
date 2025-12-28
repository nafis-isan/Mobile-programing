import 'user_service.dart';

class AuthService {
  final _userService = UserService();

  Future<bool> login(String username, String password) async {
    return _userService.login(username, password);
  }
}
