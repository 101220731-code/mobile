class User {
  final String name;
  final String email;
  final String? password;
  final String? address;
  final String? phone;

  User({
    required this.name,
    required this.email,
    this.password,
    this.address,
    this.phone,
  });

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      password: map['password'], // nullable
      address: map['address'],
      phone: map['phone'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'address': address,
      'phone': phone,
    };
  }
}
