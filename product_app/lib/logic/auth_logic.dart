import '../entities/user.dart';

bool login(String username, String password) {
  return username == hardcodedUser.username &&
         password == hardcodedUser.password;
}
