class UserModel {
  final String id;
  final String? name;
  final String? email;

  UserModel({
    required this.id,
    this.name,
    this.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> data) {
    return UserModel(
      id: data['id'] ?? "",
      name: data['name'],
      email: data['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
    };
  }

  factory UserModel.fromFirebaseUser(dynamic user) {
    return UserModel(
      id: user.id,
      name: user.displayName,
      email: user.email,
    );
  }

  UserModel copyWith({
    String? name,
    String? email,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      );
  }
}
