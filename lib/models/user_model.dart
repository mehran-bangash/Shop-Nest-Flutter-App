class UserModel {
  final String userId;
  final String fullName;
  final String email;
  final String address;
  final String profileImageUrl;

  UserModel({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.address,
    required this.profileImageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      "userId": userId,
      "fullName": fullName,
      "email": email,
      "address": address,
      "profileImageUrl": profileImageUrl,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      userId: map["userId"] ?? '',
      fullName: map["fullName"] ?? '',
      email: map["email"] ?? '',
      address: map["address"] ?? '',
      profileImageUrl: map["profileImageUrl"] ?? '',
    );
  }
}
