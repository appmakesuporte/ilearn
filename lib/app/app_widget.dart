import 'package:flutter/material.dart';
import 'package:ilearn/app/ui/splash/splash_screen.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'iLearn',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        //'/login': (_) => const LoginScreen(),
        //'/register': (_) => const RegisterScreen(),
        //'/home': (_) => const HomeScreen(),
      },
    );
  }
}
