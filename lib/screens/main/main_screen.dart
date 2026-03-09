import 'package:flutter/material.dart';
import 'package:untitled15/components/side_menu.dart';
import 'package:untitled15/responsive.dart';
import 'package:untitled15/screens/email/email_screen.dart';
import 'package:untitled15/models/Email.dart';
import 'components/list_of_emails.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // 🔹 Default qilib birinchi emailni tanlab qo‘yamiz
    final Email firstEmail = emails.first;

    return Scaffold(
      body: Responsive(
        // 📱 Mobil ekran: faqat email ro‘yxati chiqadi
        mobile: const ListOfEmails(),

        // 💻 Tablet ekran: email ro‘yxati va email tafsiloti yonma-yon
        tablet: Row(
          children: [
            const Expanded(
              flex: 6,
              child: ListOfEmails(),
            ),
            Expanded(
              flex: 9,
              child: EmailScreen(
                key: UniqueKey(),
                email: firstEmail,
              ),
            ),
          ],
        ),

        // 🖥️ Desktop ekran: yon menyu, email ro‘yxati va email tafsiloti
        desktop: Row(
          children: [
            Expanded(
              flex: size.width > 1340 ? 2 : 4,
              child: const SideMenu(),
            ),
            const Expanded(
              flex: 5,
              child: ListOfEmails(),
            ),
            Expanded(
              flex: size.width > 1340 ? 8 : 10,
              child: EmailScreen(
                key: UniqueKey(),
                email: firstEmail,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
