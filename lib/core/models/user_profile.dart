class UserProfile {
  final String id;
  final String name;
  final String userId;
  final String profileImage;
  final int followers;
  final int following;
  final int blocked;
  final bool isVipMember;

  UserProfile({
    required this.id,
    required this.name,
    required this.userId,
    required this.profileImage,
    required this.followers,
    required this.following,
    required this.blocked,
    this.isVipMember = false,
  });

  // Dummy current user data
  static UserProfile getCurrentUser() {
    return UserProfile(
      id: '12345',
      name: 'Fahad Qasim',
      userId: '46394',
      profileImage: 'https://i.pravatar.cc/300?img=13',
      followers: 15420,
      following: 892,
      blocked: 5,
      isVipMember: true,
    );
  }
}
