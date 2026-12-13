import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'app/providers.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final container = ProviderContainer();
  // Saat app dibuka, tulis ulang triggers.json dan daftarkan ulang geofence
  // (mis. setelah update app atau izin lokasi baru diberikan).
  container.read(triggerRepositoryProvider).exportForNative().ignore();
  runApp(UncontrolledProviderScope(container: container, child: const BanguninApp()));
}
