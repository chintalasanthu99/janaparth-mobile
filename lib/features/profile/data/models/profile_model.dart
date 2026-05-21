class ProfileModel {

  const ProfileModel({
    required this.id,
    required this.name,
    required this.mobile,
    required this.email,
    required this.profileImageUrl,
  });

  final String id;

  final String name;

  final String mobile;

  final String email;

  final String? profileImageUrl;

  factory ProfileModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return ProfileModel(
      id:
          json['id']
              ?.toString() ??
          '',

      name:
          json['name']
              ?.toString() ??
          '',

      mobile:
          json['mobile']
              ?.toString() ??
          '',

      email:
          json['email']
              ?.toString() ??
          '',

      profileImageUrl:
          json['profileImageUrl']
              ?.toString(),
    );
  }

  Map<String, dynamic> toJson() {

    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      'email': email,
      'profileImageUrl':
          profileImageUrl,
    };
  }

  ProfileModel copyWith({
    String? id,
    String? name,
    String? mobile,
    String? email,
    String? profileImageUrl,
  }) {

    return ProfileModel(
      id: id ?? this.id,

      name:
          name ?? this.name,

      mobile:
          mobile ?? this.mobile,

      email:
          email ?? this.email,

      profileImageUrl:
          profileImageUrl ??
              this.profileImageUrl,
    );
  }
}