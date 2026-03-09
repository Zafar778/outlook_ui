import 'package:flutter/material.dart';
import 'package:websafe_svg/websafe_svg.dart';

import '../constants.dart';

class Tags extends StatelessWidget {
  const Tags({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textStyle = (Theme.of(context).textTheme.labelLarge ?? const TextStyle())
        .copyWith(color: kGrayColor);

    return Column(
      children: [
        Row(
          children: [
            WebsafeSvg.asset("assets/Icons/Angle down.svg", width: 16),
            const SizedBox(width: kDefaultPadding / 4),
            WebsafeSvg.asset("assets/Icons/Markup.svg", width: 20),
            const SizedBox(width: kDefaultPadding / 2),
            Text("Tags", style: textStyle),
            const Spacer(),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 20),
              color: kGrayColor,
              tooltip: 'Add new tag',
            ),
          ],
        ),
        const SizedBox(height: kDefaultPadding / 2),
        buildTag(context, color: const Color(0xFF23CF91), title: "Design"),
        buildTag(context, color: const Color(0xFF3A6FF7), title: "Work"),
        buildTag(context, color: const Color(0xFFF3CF50), title: "Friends"),
        buildTag(context, color: const Color(0xFF8338E1), title: "Family"),
      ],
    );
  }

  InkWell buildTag(BuildContext context,
      {required Color color, required String title}) {
    final textStyle = (Theme.of(context).textTheme.labelMedium ?? const TextStyle())
        .copyWith(color: kGrayColor);

    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.fromLTRB(kDefaultPadding * 1.5, 10, 0, 10),
        child: Row(
          children: [
            WebsafeSvg.asset(
              "assets/Icons/Markup filled.svg",
              height: 18,
              colorFilter:ColorFilter.mode(color, BlendMode.srcIn),
            ),
            const SizedBox(width: kDefaultPadding / 2),
            Text(title, style: textStyle),
          ],
        ),
      ),
    );
  }
}
