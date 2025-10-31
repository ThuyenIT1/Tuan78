class UserProfile {
  final String name;
  final String title;
  final String bio;
  final String email;
  final String phone;
  final String location;
  final String birthday;
  final String profileImage;

  UserProfile({
    required this.name,
    required this.title,
    required this.bio,
    required this.email,
    required this.phone,
    required this.location,
    required this.birthday,
    required this.profileImage,
  });

  // Sample data
  static UserProfile getSampleProfile() {
    return UserProfile(
      name: 'Huỳnh Ngọc An Thuyên',
      title: 'Sofware Engineer',
      bio: 'Passionate about creating beautiful mobile applications with Flutter. Love to learn new technologies and share knowledge with the community.',
      email: 'thuyenhna.22it@vku.udn.vn',
      phone: '+84 123 456 789',
      location: 'Ho Chi Minh City, Vietnam',
      birthday: '01/01/2000',
      profileImage: 'assets/images/profile.jpg',
    );
  }
}
