class UserModel {
  final String id;
  final String name;
  final String email;
  final String cvUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.cvUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      cvUrl: json['cvUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'cvUrl': cvUrl,
    };
  }
}
