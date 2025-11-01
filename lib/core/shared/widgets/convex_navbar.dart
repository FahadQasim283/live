// lib/widgets/convex_bottom_bar.dart
import 'package:flutter/material.dart';

typedef OnTapIndex = void Function(int index);

class ConvexBottomBar extends StatelessWidget {
  final int selectedIndex;
  final List<ConvexBarItem> items;
  final OnTapIndex onTap;
  final Color backgroundColor;
  final Color activeColor;
  final Color inactiveColor;
  final double height;
  final double convexRadius; // how deep the convex is
  final Duration animationDuration;

  const ConvexBottomBar({
    Key? key,
    required this.items,
    required this.onTap,
    this.selectedIndex = 0,
    this.backgroundColor = Colors.white,
    this.activeColor = Colors.blue,
    this.inactiveColor = Colors.grey,
    this.height = 72,
    this.convexRadius = 28,
    this.animationDuration = const Duration(milliseconds: 300),
  }) : assert(items.length >= 2),
       super(key: key);

  @override
  Widget build(BuildContext context) {
    final int count = items.length;
    return SizedBox(
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background with convex notch
          Positioned.fill(
            child: CustomPaint(
              painter: _ConvexBackgroundPainter(
                color: backgroundColor,
                notchCenterFraction: (selectedIndex / (count - 1)),
                radius: convexRadius,
              ),
            ),
          ),
          // Items row
          Positioned.fill(
            child: Row(
              children: List.generate(count, (i) {
                final item = items[i];
                return Expanded(
                  child: _ConvexBarButton(
                    index: i,
                    isSelected: i == selectedIndex,
                    item: item,
                    activeColor: activeColor,
                    inactiveColor: inactiveColor,
                    onTap: onTap,
                    animationDuration: animationDuration,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class ConvexBarItem {
  final IconData icon;
  final String? label;
  final Widget? activeIcon;

  ConvexBarItem({required this.icon, this.label, this.activeIcon});
}

class _ConvexBarButton extends StatelessWidget {
  final int index;
  final bool isSelected;
  final ConvexBarItem item;
  final Color activeColor;
  final Color inactiveColor;
  final OnTapIndex onTap;
  final Duration animationDuration;
  const _ConvexBarButton({
    Key? key,
    required this.index,
    required this.isSelected,
    required this.item,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
    required this.animationDuration,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? activeColor : inactiveColor;
    // Raise selected item slightly to accentuate convex
    final verticalOffset = isSelected ? -14.0 : 0.0;

    return InkWell(
      onTap: () => onTap(index),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: AnimatedContainer(
        duration: animationDuration,
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        transform: Matrix4.translationValues(0, verticalOffset, 0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: animationDuration,
              child: isSelected && item.activeIcon != null
                  ? SizedBox(key: ValueKey('active-$index'), height: 28, child: item.activeIcon)
                  : Icon(item.icon, key: ValueKey('icon-$index'), color: color),
            ),
            if (item.label != null)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(item.label!, style: TextStyle(fontSize: 12, color: color)),
              ),
          ],
        ),
      ),
    );
  }
}

class _ConvexBackgroundPainter extends CustomPainter {
  final Color color;
  final double notchCenterFraction; // 0..1 across width
  final double radius;

  _ConvexBackgroundPainter({
    required this.color,
    required this.notchCenterFraction,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final w = size.width;
    final h = size.height;
    final cx = w * notchCenterFraction;
    final notchWidth = radius * 2.6;
    final left = cx - notchWidth / 2;
    final right = cx + notchWidth / 2;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(left - 16, 0)
      // curve down to create convex notch
      ..cubicTo(left - 8, 0, left + radius * 0.15, radius * 0.25, left + radius * 0.5, radius * 0.6)
      ..quadraticBezierTo(cx, radius * 1.6, right - radius * 0.5, radius * 0.6)
      ..cubicTo(right - radius * 0.15, radius * 0.25, right + 8, 0, right + 16, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    // Draw shadow for elevation effect
    canvas.drawShadow(path, Colors.black.withOpacity(0.15), 8.0, true);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ConvexBackgroundPainter old) {
    return old.color != color ||
        old.notchCenterFraction != notchCenterFraction ||
        old.radius != radius;
  }
}
