enum StreamType { video, audio, gaming, music }

class LiveStreamer {
  final String id;
  final String name;
  final String profileImage;
  final int viewerCount;
  final StreamType streamType;
  final bool isLive;

  LiveStreamer({
    required this.id,
    required this.name,
    required this.profileImage,
    required this.viewerCount,
    required this.streamType,
    this.isLive = true,
  });

  String get streamTypeLabel {
    switch (streamType) {
      case StreamType.video:
        return 'Video Call';
      case StreamType.audio:
        return 'Audio Call';
      case StreamType.gaming:
        return 'Gaming';
      case StreamType.music:
        return 'Music';
    }
  }

  // Dummy data generator
  static List<LiveStreamer> getDummyLiveStreamers() {
    return [
      LiveStreamer(
        id: '1',
        name: 'Sophia Rose',
        profileImage: 'https://i.pravatar.cc/400?img=47',
        viewerCount: 2341,
        streamType: StreamType.video,
      ),
      LiveStreamer(
        id: '2',
        name: 'Alex Martinez',
        profileImage: 'https://i.pravatar.cc/400?img=33',
        viewerCount: 1856,
        streamType: StreamType.gaming,
      ),
      LiveStreamer(
        id: '3',
        name: 'Jessica Lee',
        profileImage: 'https://i.pravatar.cc/400?img=45',
        viewerCount: 1523,
        streamType: StreamType.music,
      ),
      LiveStreamer(
        id: '4',
        name: 'Ryan Cooper',
        profileImage: 'https://i.pravatar.cc/400?img=52',
        viewerCount: 1289,
        streamType: StreamType.video,
      ),
      LiveStreamer(
        id: '5',
        name: 'Olivia Brown',
        profileImage: 'https://i.pravatar.cc/400?img=29',
        viewerCount: 1045,
        streamType: StreamType.audio,
      ),
      LiveStreamer(
        id: '6',
        name: 'James Wilson',
        profileImage: 'https://i.pravatar.cc/400?img=59',
        viewerCount: 987,
        streamType: StreamType.gaming,
      ),
      LiveStreamer(
        id: '7',
        name: 'Emily Davis',
        profileImage: 'https://i.pravatar.cc/400?img=24',
        viewerCount: 876,
        streamType: StreamType.video,
      ),
      LiveStreamer(
        id: '8',
        name: 'Daniel Taylor',
        profileImage: 'https://i.pravatar.cc/400?img=68',
        viewerCount: 754,
        streamType: StreamType.music,
      ),
    ];
  }
}
