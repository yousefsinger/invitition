import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'invitation_page/invitation_page.dart';
import 'invitation_page/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const WeddingInvitationApp(),
  );
}

class WeddingInvitationApp extends StatelessWidget {
  const WeddingInvitationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(
        390,
        844,
      ),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Ashraf & Shahd',
          theme: ThemeData(
            scaffoldBackgroundColor:
            Colors.black,
          ),
          home:  SplashPage(),        );
      },
      child: const InvitationPage(),
    );
  }
}