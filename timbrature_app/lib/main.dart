import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/timbrature_provider.dart';
import 'screens/home_screen.dart';
import 'screens/transfers_screen.dart';
import 'screens/report_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;
  final List<Widget> _pages = const [HomeScreen(), TransfersScreen(), ReportScreen()];

  @override
  Widget build(BuildContext context) {
    final primaryYellow = const Color(0xFFFFC107);
    return ChangeNotifierProvider(
      create: (_) => TimbratureProvider()..loadAll(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Timbrature',
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(seedColor: primaryYellow, brightness: Brightness.dark, primary: primaryYellow),
          appBarTheme: AppBarTheme(backgroundColor: Colors.black87, foregroundColor: Colors.white),
          elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(backgroundColor: primaryYellow, foregroundColor: Colors.black)),
        ),
        home: Builder(builder: (context) {
          return Scaffold(
            body: _pages[_selectedIndex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (i) => setState(() => _selectedIndex = i),
              selectedItemColor: primaryYellow,
              unselectedItemColor: Colors.grey,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.fingerprint), label: 'Timbrature'),
                BottomNavigationBarItem(icon: Icon(Icons.card_travel), label: 'Trasferte'),
                BottomNavigationBarItem(icon: Icon(Icons.insert_drive_file), label: 'Report'),
              ],
            ),
          );
        }),
      ),
    );
  }
}
