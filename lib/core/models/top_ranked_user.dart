class TopRankedUser {
  final String id;
  final String name;
  final String profileImage;
  final String agencyCode;
  final int hosts;
  final int diamonds;
  final int rank;

  TopRankedUser({
    required this.id,
    required this.name,
    required this.profileImage,
    required this.agencyCode,
    required this.hosts,
    required this.diamonds,
    required this.rank,
  });

  // Dummy data generator
  static List<TopRankedUser> getDummyTopRanked() {
    return [
      TopRankedUser(
        id: '1',
        name: 'Sarah Johnson',
        profileImage: 'https://i.pravatar.cc/300?img=1',
        agencyCode: 'AG-001',
        hosts: 1250,
        diamonds: 125000,
        rank: 1,
      ),
      TopRankedUser(
        id: '2',
        name: 'Emma Williams',
        profileImage: 'https://i.pravatar.cc/300?img=5',
        agencyCode: 'AG-002',
        hosts: 1100,
        diamonds: 98000,
        rank: 2,
      ),
      TopRankedUser(
        id: '3',
        name: 'Mike Chen',
        profileImage: 'https://i.pravatar.cc/300?img=12',
        agencyCode: 'AG-003',
        hosts: 950,
        diamonds: 87500,
        rank: 3,
      ),
      TopRankedUser(
        id: '4',
        name: 'Lisa Anderson',
        profileImage: 'https://i.pravatar.cc/300?img=9',
        agencyCode: 'AG-004',
        hosts: 890,
        diamonds: 76000,
        rank: 4,
      ),
      TopRankedUser(
        id: '5',
        name: 'David Kim',
        profileImage: 'https://i.pravatar.cc/300?img=15',
        agencyCode: 'AG-005',
        hosts: 820,
        diamonds: 69500,
        rank: 5,
      ),
    ];
  }
}
