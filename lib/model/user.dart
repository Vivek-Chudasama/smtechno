class User {
  final int? id;
  final String name;
  final String mobile;
  final String email;
  final String gender;

  User({
    this.id,
    required this.name,
    required this.mobile,
    required this.email,
    required this.gender,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      'email': email,
      'gender': gender,
    };
  }
}
