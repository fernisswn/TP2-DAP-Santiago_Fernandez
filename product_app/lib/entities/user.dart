class User {
  String username;
  String password;

  User({
    required this.username,
    required this.password,
  });
}

User hardcodedUser = User(
  username: 'admin',
  password: '1234',
);