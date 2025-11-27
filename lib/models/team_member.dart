class TeamMember {
  final String id;
  final String name;
  final String email;
  final String profileImage;
  final String role;

  TeamMember({
    required this.id,
    required this.name,
    required this.email,
    required this.profileImage,
    this.role = 'Member',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profileImage': profileImage,
      'role': role,
    };
  }

  factory TeamMember.fromJson(Map<String, dynamic> json) {
    return TeamMember(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      profileImage: json['profileImage'] ?? '',
      role: json['role'] ?? 'Member',
    );
  }
}