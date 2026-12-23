class UserModel {
  final String name;
  final String phone;
  final String email;

  UserModel({required this.name, required this.phone, required this.email});

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
    name: map['name'] ?? '',
    phone: map['phone'] ?? '',
    email: map['email'] ?? '',
  );

  Map<String, dynamic> toMap() =>
      {'name': name, 'phone': phone, 'email': email};
}