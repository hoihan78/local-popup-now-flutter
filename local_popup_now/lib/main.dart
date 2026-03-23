import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/popup_provider.dart';
import 'screens/list_screen.dart';
import 'screens/map_screen.dart';

void main() {
  runApp(const LocalPopupNowApp());
}

class LocalPopupNowApp extends StatelessWidget {
  const LocalPopupNowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PopupProvider()..initialize(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: '로컬 팝업 나우',
        locale: const Locale('ko', 'KR'),
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.deepPurple,
          fontFamily: 'Pretendard',
          appBarTheme: const AppBarTheme(centerTitle: true),
          inputDecorationTheme: const InputDecorationTheme(
            border: OutlineInputBorder(),
          ),
        ),
        home: const _HomeScreen(),
      ),
    );
  }
}

class _HomeScreen extends StatefulWidget {
  const _HomeScreen();

  @override
  State<_HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<_HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    const pages = [MapScreen(), ListScreen()];
    const titles = ['지도', '리스트'];

    return Scaffold(
      appBar: AppBar(title: Text('로컬 팝업 나우 - ${titles[_index]}')),
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map), label: '지도'),
          NavigationDestination(
            icon: Icon(Icons.view_list_outlined),
            selectedIcon: Icon(Icons.view_list),
            label: '리스트',
          ),
        ],
      ),
    );
  }
}
