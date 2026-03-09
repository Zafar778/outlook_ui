import 'package:flutter/material.dart';
import 'package:websafe_svg/websafe_svg.dart';

import '../constants.dart';
import 'counter_badge.dart';

class SideMenuItem extends StatelessWidget {
  const SideMenuItem({
    Key? key,
    required this.isActive,
    this.isHover = false,
    this.itemCount,
    this.showBorder = true,
    required this.iconSrc,
    required this.title,
    required this.press,
  }) : super(key: key);

  final bool isActive;
  final bool isHover;
  final bool showBorder;
  final int? itemCount;
  final String iconSrc;
  final String title;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    final textStyle =
    (Theme.of(context).textTheme.titleMedium ?? const TextStyle()).copyWith(
      color: (isActive || isHover) ? kTextColor : kGrayColor,
    );

    return Padding(
      padding: const EdgeInsets.only(top: kDefaultPadding),
      child: InkWell(
        onTap: press,
        child: Row(
          children: [
            (isActive || isHover)
                ? WebsafeSvg.asset(
              "assets/Icons/Angle right.svg",
              width: 15,
            )
                : const SizedBox(width: 15),
            const SizedBox(width: kDefaultPadding / 4),
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(bottom: 15, right: 5),
                decoration: showBorder
                    ? const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Color(0xFFDFE2EF)),
                  ),
                )
                    : null,
                child: Row(
                  children: [
                    WebsafeSvg.asset(
                      iconSrc,
                      height: 20,
                      // 🔧 Yangi to‘g‘ri usul:
                      colorFilter: ColorFilter.mode(
                        (isActive || isHover) ? kPrimaryColor : kGrayColor,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: kDefaultPadding * 0.75),
                    Text(
                      title,
                      style: textStyle,
                    ),
                    const Spacer(),
                    if (itemCount != null) CounterBadge(count: itemCount!),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
