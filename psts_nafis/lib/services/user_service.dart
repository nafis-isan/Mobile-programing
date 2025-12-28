import '../models/user.dart';

class UserService {
  static final UserService _instance = UserService._internal();
  factory UserService() => _instance;
  UserService._internal();

  final List<User> _users = [
    User(name: 'Nafis', username: 'nafis', password: '123098'),
  ];

  Future<bool> register(User user) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate API call

    // Check if username already exists
    if (_users.any(
      (u) => u.username.toLowerCase() == user.username.toLowerCase(),
    )) {
      return false;
    }

    _users.add(user);
    return true;
  }

  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate API call

    return _users.any(
      (u) =>
          u.username.toLowerCase() == username.toLowerCase() &&
          u.password == password,
    );
  }
}
