import 'package:flutter/material.dart';

class QuranPageCard extends StatelessWidget {
  final Widget child;

  const QuranPageCard({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Card(
        color: const Color(0xffFFFDF7),
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: child,
      ),
    );
  }
}