import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'add_data_page.dart';
import 'view_data_page.dart';

void main() async {
  // 1. تأكد من تهيئة Flutter
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // 2. تهيئة Firebase مع معالجة الأخطاء
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print("Firebase Initialized Successfully");
  } catch (e) {
    print("Firebase Initialization Error: $e");
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color goldColor = Color(0xFFD4AF37);
    const Color greenColor = Color(0xFF2E7D32);

    return MaterialApp(
      debugShowCheckedModeBanner: false, // إخفاء علامة الـ Debug
      title: 'Firebase App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: greenColor,
          primary: greenColor,
          secondary: goldColor,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: greenColor,
          foregroundColor: goldColor,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: goldColor,
            foregroundColor: Colors.white,
          ),
        ),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    const AddDataPage(),
    const ViewDataPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFFD4AF37),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'إضافة'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'عرض'),
        ],
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
