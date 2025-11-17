class User {
  final String id;
  final String email;
  final String password; // In real app, this should be hashed
  final String role; // 'admin' or 'user'
  final String name;
  final String phone;

  User({
    required this.id,
    required this.email,
    required this.password,
    required this.role,
    required this.name,
    required this.phone,
  });

  // Convert to JSON for storage/API
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'password': password,
      'role': role,
      'name': name,
      'phone': phone,
    };
  }

  // Create from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      password: json['password'],
      role: json['role'],
      name: json['name'],
      phone: json['phone'] ?? json['phoneNumber'] ?? '',
    );
  }
}
