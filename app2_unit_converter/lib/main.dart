import 'package:flutter/material.dart';
import 'screens/cgpa_tab.dart';
import 'screens/converter_tab.dart';

void main() {
  runApp(const UnitApp());
}

class UnitApp extends StatelessWidget {
  const UnitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unit and CGPA Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF1E1E24),
      ),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Smart Calculator'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Converter'),
                Tab(text: 'CGPA'),
              ],
            ),
          ),
          body: const TabBarView(children: [ConverterTab(), CgpaTab()]),
        ),
      ),
    );
  }
}
