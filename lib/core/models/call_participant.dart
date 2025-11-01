class CallParticipant {
  final String id;
  final String name;
  final String profileImage;
  final bool isMuted;
  final bool isVideoOn;
  final bool isHost;

  CallParticipant({
    required this.id,
    required this.name,
    required this.profileImage,
    this.isMuted = false,
    this.isVideoOn = true,
    this.isHost = false,
  });

  // Get dummy participants for testing
  static List<CallParticipant> getDummyParticipants() {
    return [
      CallParticipant(
        id: '1',
        name: 'Host User',
        profileImage: 'https://i.pravatar.cc/150?img=1',
        isHost: true,
        isVideoOn: true,
        isMuted: false,
      ),
      CallParticipant(
        id: '2',
        name: 'John Doe',
        profileImage: 'https://i.pravatar.cc/150?img=2',
        isVideoOn: true,
        isMuted: false,
      ),
      CallParticipant(
        id: '3',
        name: 'Jane Smith',
        profileImage: 'https://i.pravatar.cc/150?img=3',
        isVideoOn: false,
        isMuted: true,
      ),
      CallParticipant(
        id: '4',
        name: 'Mike Johnson',
        profileImage: 'https://i.pravatar.cc/150?img=4',
        isVideoOn: true,
        isMuted: false,
      ),
      CallParticipant(
        id: '5',
        name: 'Sarah Wilson',
        profileImage: 'https://i.pravatar.cc/150?img=5',
        isVideoOn: true,
        isMuted: true,
      ),
      CallParticipant(
        id: '6',
        name: 'Alex Brown',
        profileImage: 'https://i.pravatar.cc/150?img=6',
        isVideoOn: false,
        isMuted: false,
      ),
    ];
  }
}
