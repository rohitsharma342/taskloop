class User {
  final String id;
  final String name;
  final String email;
  final String profileImage;
  final bool notificationsEnabled;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.profileImage,
    this.notificationsEnabled = true,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImage,
    bool? notificationsEnabled,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profileImage': profileImage,
      'notificationsEnabled': notificationsEnabled,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      profileImage: json['profileImage'] ?? '',
      notificationsEnabled: json['notificationsEnabled'] ?? true,
    );
  }
}