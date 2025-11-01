class VirtualGift {
  final String id;
  final String name;
  final String imageUrl;
  final int value; // Virtual currency value
  final DateTime receivedAt;
  final String senderName;
  final String senderImage;

  VirtualGift({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.value,
    required this.receivedAt,
    required this.senderName,
    required this.senderImage,
  });

  // Get dummy virtual gifts for testing
  static List<VirtualGift> getDummyGifts() {
    return [
      VirtualGift(
        id: '1',
        name: 'Rose',
        imageUrl: 'https://cdn-icons-png.flaticon.com/512/2331/2331966.png',
        value: 10,
        receivedAt: DateTime.now().subtract(const Duration(hours: 2)),
        senderName: 'John Doe',
        senderImage: 'https://i.pravatar.cc/150?img=1',
      ),
      VirtualGift(
        id: '2',
        name: 'Diamond',
        imageUrl: 'https://cdn-icons-png.flaticon.com/512/3522/3522191.png',
        value: 100,
        receivedAt: DateTime.now().subtract(const Duration(hours: 5)),
        senderName: 'Jane Smith',
        senderImage: 'https://i.pravatar.cc/150?img=2',
      ),
      VirtualGift(
        id: '3',
        name: 'Crown',
        imageUrl: 'https://cdn-icons-png.flaticon.com/512/2553/2553642.png',
        value: 500,
        receivedAt: DateTime.now().subtract(const Duration(days: 1)),
        senderName: 'Alex Johnson',
        senderImage: 'https://i.pravatar.cc/150?img=3',
      ),
    ];
  }
}
