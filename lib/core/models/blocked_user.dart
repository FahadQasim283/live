class BlockedUser {
  final String id;
  final String name;
  final String profileImage;
  final String userId;
  final DateTime blockedAt;

  BlockedUser({
    required this.id,
    required this.name,
    required this.profileImage,
    required this.userId,
    required this.blockedAt,
  });

  // Get dummy blocked users for testing
  static List<BlockedUser> getDummyBlockedUsers() {
    return [
      BlockedUser(
        id: '1',
        name: 'Toxic User',
        profileImage: 'https://i.pravatar.cc/150?img=10',
        userId: 'ID: 1234567',
        blockedAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      BlockedUser(
        id: '2',
        name: 'Spam Account',
        profileImage: 'https://i.pravatar.cc/150?img=11',
        userId: 'ID: 2345678',
        blockedAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
      BlockedUser(
        id: '3',
        name: 'Annoying Person',
        profileImage: 'https://i.pravatar.cc/150?img=12',
        userId: 'ID: 3456789',
        blockedAt: DateTime.now().subtract(const Duration(days: 15)),
      ),
      BlockedUser(
        id: '4',
        name: 'Rude Commenter',
        profileImage: 'https://i.pravatar.cc/150?img=13',
        userId: 'ID: 4567890',
        blockedAt: DateTime.now().subtract(const Duration(days: 20)),
      ),
      BlockedUser(
        id: '5',
        name: 'Fake Profile',
        profileImage: 'https://i.pravatar.cc/150?img=14',
        userId: 'ID: 5678901',
        blockedAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
    ];
  }
}
