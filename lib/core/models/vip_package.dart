enum VipType { vvip, king, host, vip }

class VipPackage {
  final VipType type;
  final String name;
  final String imageUrl;
  final int amount; // Amount in currency
  final String description;
  final List<String> features;

  VipPackage({
    required this.type,
    required this.name,
    required this.imageUrl,
    required this.amount,
    required this.description,
    required this.features,
  });

  // Get all VIP packages
  static List<VipPackage> getAllPackages() {
    return [
      VipPackage(
        type: VipType.vvip,
        name: 'VVIP',
        imageUrl: 'https://cdn-icons-png.flaticon.com/512/2553/2553642.png', // Crown
        amount: 30000,
        description: 'Ultimate premium experience',
        features: [
          'Exclusive VVIP badge',
          'Priority support 24/7',
          'Unlimited gifts',
          'Special chat effects',
          'Private streams access',
          'Custom profile themes',
        ],
      ),
      VipPackage(
        type: VipType.king,
        name: 'King',
        imageUrl: 'https://cdn-icons-png.flaticon.com/512/3406/3406886.png', // King crown
        amount: 25000,
        description: 'Royal treatment for kings',
        features: [
          'King badge',
          'Priority in chat',
          'Special emotes',
          'VIP room access',
          'Monthly rewards',
          'No ads',
        ],
      ),
      VipPackage(
        type: VipType.host,
        name: 'Host',
        imageUrl: 'https://cdn-icons-png.flaticon.com/512/2040/2040946.png', // Star
        amount: 100,
        description: 'Perfect for content creators',
        features: [
          'Host badge',
          'Stream priority',
          'Analytics access',
          'Custom emotes',
          'Verified status',
        ],
      ),
      VipPackage(
        type: VipType.vip,
        name: 'VIP',
        imageUrl: 'https://cdn-icons-png.flaticon.com/512/3295/3295673.png', // Diamond
        amount: 20000,
        description: 'Premium membership benefits',
        features: [
          'VIP badge',
          'Ad-free experience',
          'Special chat color',
          'Priority support',
          'Exclusive content',
        ],
      ),
    ];
  }
}
