import 'package:flutter/material.dart';

import '../constants.dart';
import '../extensions.dart';

class CounterBadge extends StatelessWidget {
  const CounterBadge({
    Key? key,
    required this.count,
  }) : super(key: key);

  final int count;

  @override
  Widget build(BuildContext context) {
    final textStyle = (Theme.of(context).textTheme.labelSmall ?? const TextStyle())
        .copyWith(
      fontWeight: FontWeight.w500,
      color: Colors.white,
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: kBadgeColor,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Text(
        count.toString(),
        style: textStyle,
      ),
    ).addNeumorphism(
      offset: const Offset(4, 4),
      borderRadius: 9,
      blurRadius: 4,
      topShadowColor: Colors.white,
      bottomShadowColor: const Color(0xFF30384D).withOpacity(0.3),
    );
  }
}
