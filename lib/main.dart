import 'package:flutter/material.dart';

void main() {
  runApp(const OtanInvestApp());
}

const blue = Color(0xFF00A6C7);
const gold = Color(0xFFFFD34E);

class OtanInvestApp extends StatelessWidget {
  const OtanInvestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OTAN INVEST',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget menuButton(
    BuildContext context,
    String text,
    IconData icon,
    Color color,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 68,
      child: ElevatedButton.icon(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(text)),
          );
        },
        icon: Icon(icon, size: 28),
        label: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: gold, width: 2),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF007FAD),
              Color(0xFF00B9D4),
              Color(0xFFE0F8FF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),

                const Icon(
                  Icons.wb_sunny,
                  size: 105,
                  color: gold,
                ),

                const SizedBox(height: 15),

                const Icon(
                  Icons.flutter_dash,
                  size: 105,
                  color: gold,
                ),

                const SizedBox(height: 15),

                const Text(
                  'OTAN INVEST',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 37,
                    fontWeight: FontWeight.bold,
                    color: gold,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 45),

                menuButton(
                  context,
                  'Тіркелу / Регистрация',
                  Icons.person_add_alt_1,
                  blue,
                ),

                const SizedBox(height: 18),

                menuButton(
                  context,
                  'Кіру / Вход',
                  Icons.login,
                  Colors.white,
                ),

                const SizedBox(height: 18),

                menuButton(
                  context,
                  'Жобаларды көру / Посмотреть проекты',
                  Icons.business_center,
                  Color(0xFFD99C13),
                ),

                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
