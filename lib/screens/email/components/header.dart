import 'package:flutter/material.dart';
import 'package:untitled15/responsive.dart';
import 'package:websafe_svg/websafe_svg.dart';

import '../../../constants.dart';

class Header extends StatelessWidget {
  const Header({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(kDefaultPadding),
      child: Row(
        children: [
          // Mobil ekranda "orqaga" tugma kerak bo‘ladi
          if (Responsive.isMobile(context)) const BackButton(),

          IconButton(
            icon: WebsafeSvg.asset(
              "assets/Icons/Trash.svg",
              width: 24,
              colorFilter: const ColorFilter.mode(kGrayColor, BlendMode.srcIn),
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: WebsafeSvg.asset(
              "assets/Icons/Reply.svg",
              width: 24,
              colorFilter: const ColorFilter.mode(kGrayColor, BlendMode.srcIn),
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: WebsafeSvg.asset(
              "assets/Icons/Reply all.svg",
              width: 24,
              colorFilter: const ColorFilter.mode(kGrayColor, BlendMode.srcIn),
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: WebsafeSvg.asset(
              "assets/Icons/Transfer.svg",
              width: 24,
              colorFilter: const ColorFilter.mode(kGrayColor, BlendMode.srcIn),
            ),
            onPressed: () {},
          ),
          const Spacer(),

          // Print faqat desktopda chiqadi
          if (Responsive.isDesktop(context))
            IconButton(
              icon: WebsafeSvg.asset(
                "assets/Icons/Printer.svg",
                width: 24,
                colorFilter: const ColorFilter.mode(kGrayColor, BlendMode.srcIn),
              ),
              onPressed: () {},
            ),

          IconButton(
            icon: WebsafeSvg.asset(
              "assets/Icons/Markup.svg",
              width: 24,
              colorFilter: const ColorFilter.mode(kGrayColor, BlendMode.srcIn),
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: WebsafeSvg.asset(
              "assets/Icons/More vertical.svg",
              width: 24,
              colorFilter: const ColorFilter.mode(kGrayColor, BlendMode.srcIn),
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
