class UserModel {
  final String id;
  final String name;
  final String role;
  final String roleLabel;
  final String email;
  final String phone;
  final String department;
  final String avatar;
  final String? token;

  const UserModel({
    required this.id,
    required this.name,
    required this.role,
    required this.roleLabel,
    required this.email,
    required this.phone,
    required this.department,
    required this.avatar,
    this.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
      roleLabel: json['roleLabel'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      department: json['department'] as String,
      avatar: json['avatar'] as String,
      token: json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'roleLabel': roleLabel,
      'email': email,
      'phone': phone,
      'department': department,
      'avatar': avatar,
      if (token != null) 'token': token,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? role,
    String? roleLabel,
    String? email,
    String? phone,
    String? department,
    String? avatar,
    String? token,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      roleLabel: roleLabel ?? this.roleLabel,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      department: department ?? this.department,
      avatar: avatar ?? this.avatar,
      token: token ?? this.token,
    );
  }

  @override
  String toString() => 'UserModel(id: $id, name: $name, role: $role)';
}
