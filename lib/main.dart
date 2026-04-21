import 'package:flutter/material.dart';

void main() {
  runApp(const SolStackApp());
}

class SolStackApp extends StatelessWidget {
  const SolStackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sol Stack ☀️',
      // تنسيق الألوان الولادي (أزرق ملكي)
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF0F2F5), // خلفية رمادية سماوية هادئة
        useMaterial3: true,
      ),
      home: const SolHomeScreen(),
    );
  }
}

// الشاشة الرئيسية - Sol Home
class SolHomeScreen extends StatelessWidget {
  const SolHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sol Home ☀️', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo[700],
        centerTitle: true,
        elevation: 4,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // أيقونة الشمس القوية
            const Icon(Icons.wb_sunny_rounded, size: 100, color: Colors.orangeAccent),
            const SizedBox(height: 30),
            const Text(
              "Welcome to Sol Station!",
              style: TextStyle(fontSize: 22, color: Colors.indigo, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            // زر الانتقال (Push)
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo[700],
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), // زوايا حادة أكثر للستايل الولادي
              ),
              onPressed: () {
                // الانتقال لشاشة التفاصيل
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SolDetailScreen()),
                );
              },
              icon: const Icon(Icons.rocket_launch, color: Colors.white),
              label: const Text("Launch to Details 🚀", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}

// شاشة التفاصيل - Sol Details
class SolDetailScreen extends StatelessWidget {
  const SolDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sol Details 🛡️'),
        backgroundColor: Colors.indigo[500],
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shield, size: 80, color: Colors.indigoAccent),
            const SizedBox(height: 20),
            const Text(
              "Detail Level Reached.\nYou are at the Top of the Stack.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.indigo, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 40),
            // زر العودة (Pop)
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.indigo, width: 2),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.keyboard_return, color: Colors.indigo),
              label: const Text("Back to Base", style: TextStyle(color: Colors.indigo, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}