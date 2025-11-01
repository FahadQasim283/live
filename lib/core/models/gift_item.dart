import 'package:flutter/material.dart';

class GiftItem {
  final String id;
  final String name;
  final IconData icon;
  final int priceINR;
  final List<Color> gradient;

  GiftItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.priceINR,
    required this.gradient,
  });

  // Get all available gifts
  static List<GiftItem> getAllGifts() {
    return [
      GiftItem(
        id: '1',
        name: 'Fish',
        icon: Icons.set_meal,
        priceINR: 10,
        gradient: [const Color(0xFF00BCD4), const Color(0xFF0097A7)],
      ),
      GiftItem(
        id: '2',
        name: 'Lion',
        icon: Icons.pets,
        priceINR: 50,
        gradient: [const Color(0xFFFF9800), const Color(0xFFF57C00)],
      ),
      GiftItem(
        id: '3',
        name: 'Heart',
        icon: Icons.favorite,
        priceINR: 20,
        gradient: [const Color(0xFFE91E63), const Color(0xFFC2185B)],
      ),
      GiftItem(
        id: '4',
        name: 'Rose',
        icon: Icons.local_florist,
        priceINR: 15,
        gradient: [const Color(0xFFFF5252), const Color(0xFFD32F2F)],
      ),
      GiftItem(
        id: '5',
        name: 'Star',
        icon: Icons.star,
        priceINR: 30,
        gradient: [const Color(0xFFFFD700), const Color(0xFFFFA500)],
      ),
      GiftItem(
        id: '6',
        name: 'Diamond',
        icon: Icons.diamond,
        priceINR: 100,
        gradient: [const Color(0xFF3F51B5), const Color(0xFF283593)],
      ),
      GiftItem(
        id: '7',
        name: 'Crown',
        icon: Icons.workspace_premium,
        priceINR: 200,
        gradient: [const Color(0xFFFFD700), const Color(0xFFFF8C00)],
      ),
      GiftItem(
        id: '8',
        name: 'Cake',
        icon: Icons.cake,
        priceINR: 25,
        gradient: [const Color(0xFFFF6B9D), const Color(0xFFC2185B)],
      ),
      GiftItem(
        id: '9',
        name: 'Coffee',
        icon: Icons.coffee,
        priceINR: 12,
        gradient: [const Color(0xFF795548), const Color(0xFF5D4037)],
      ),
      GiftItem(
        id: '10',
        name: 'Trophy',
        icon: Icons.emoji_events,
        priceINR: 150,
        gradient: [const Color(0xFFFFD700), const Color(0xFFDAA520)],
      ),
      GiftItem(
        id: '11',
        name: 'Rocket',
        icon: Icons.rocket_launch,
        priceINR: 80,
        gradient: [const Color(0xFF9C27B0), const Color(0xFF7B1FA2)],
      ),
      GiftItem(
        id: '12',
        name: 'Fire',
        icon: Icons.local_fire_department,
        priceINR: 40,
        gradient: [const Color(0xFFFF5722), const Color(0xFFE64A19)],
      ),
    ];
  }
}
