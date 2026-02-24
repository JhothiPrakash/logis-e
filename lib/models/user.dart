enum UserRole { admin, staff, viewer }

class User {
  final String id;
  final String username;
  final String password;
  final String fullName;
  final UserRole role;
  final String email;

  User({
    required this.id,
    required this.username,
    required this.password,
    required this.fullName,
    required this.role,
    required this.email,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'password': password,
      'fullName': fullName,
      'role': role.toString().split('.').last,
      'email': email,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      password: json['password'],
      fullName: json['fullName'],
      role: UserRole.values.firstWhere(
        (e) => e.toString().split('.').last == json['role'],
      ),
      email: json['email'],
    );
  }
}
