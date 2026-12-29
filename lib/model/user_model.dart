class UserModel {
  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.age,
    required this.bio,
    required this.profileImage,
    required this.interests,
  });

  final String id;
  final String fullName;
  final String email;
  final int age;
  final String bio;
  final String profileImage;
  final List<String> interests;
}
