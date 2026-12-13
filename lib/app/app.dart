import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import '../features/home/home_screen.dart';

class BanguninApp extends StatelessWidget {
  const BanguninApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bangunin',
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      home: const AppShell(),
    );
  }
}

/// Tiga tab sesuai desain: Pemicu, Riwayat, Pengaturan.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: const [
          HomeScreen(),
          _ComingSoon(title: 'Riwayat', note: 'Riwayat alarm dibuat di Milestone 4.'),
          _ComingSoon(title: 'Pengaturan', note: 'Pengaturan dibuat di Milestone 3 dan 4.'),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.place_outlined), selectedIcon: Icon(Icons.place), label: 'Pemicu'),
          NavigationDestination(icon: Icon(Icons.history), label: 'Riwayat'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Pengaturan'),
        ],
      ),
    );
  }
}

class _ComingSoon extends StatelessWidget {
  const _ComingSoon({required this.title, required this.note});
  final String title;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Padding(padding: const EdgeInsets.all(24), child: Text(note, textAlign: TextAlign.center))),
    );
  }
}
