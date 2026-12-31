import 'package:flutter/material.dart';

/// Coloured circle with an initial. The same name always gets the same colour.
class Avatar extends StatelessWidget {
  const Avatar({super.key, required this.name, this.radius = 22});

  final String name;
  final double radius;

  static const _colors = [
    Color(0xFF1264A3),
    Color(0xFF2BAC76),
    Color(0xFFE01E5A),
    Color(0xFFD98E04),
    Color(0xFF6B4FBB),
  ];

  @override
  Widget build(BuildContext context) {
    final code = name.codeUnits.fold(0, (sum, c) => sum + c);
    return CircleAvatar(
      radius: radius,
      backgroundColor: _colors[code % _colors.length],
      child: Text(
        name.isEmpty ? '?' : name.characters.first.toUpperCase(),
        style: TextStyle(
            color: Colors.white,
            fontSize: radius * 0.8,
            fontWeight: FontWeight.w600),
      ),
    );
  }
}

