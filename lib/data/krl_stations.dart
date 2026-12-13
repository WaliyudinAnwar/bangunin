import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

class KrlStation {
  const KrlStation({required this.name, required this.lines, required this.lat, required this.lng});

  factory KrlStation.fromJson(Map<String, dynamic> j) => KrlStation(
        name: j['name'] as String,
        lines: (j['lines'] as List).cast<String>(),
        lat: (j['lat'] as num).toDouble(),
        lng: (j['lng'] as num).toDouble(),
      );

  final String name;
  final List<String> lines;
  final double lat;
  final double lng;

  String get linesLabel => lines.join(' · ');
}

/// Daftar stasiun bawaan (offline). Dibuat dari OpenStreetMap oleh tool/fetch_krl_stations.dart.
abstract final class KrlStations {
  static const asset = 'assets/data/krl_stations.json';

  static Future<List<KrlStation>> load() async {
    final raw = jsonDecode(await rootBundle.loadString(asset)) as Map<String, dynamic>;
    final list = (raw['stations'] as List).cast<Map<String, dynamic>>().map(KrlStation.fromJson).toList();
    list.sort((a, b) => a.name.compareTo(b.name));
    return list;
  }

  /// Cocokkan pencarian tanpa membedakan huruf besar kecil dan tanpa kata "stasiun".
  static List<KrlStation> search(List<KrlStation> all, String query, {String? line}) {
    final q = query.toLowerCase().replaceAll('stasiun', '').trim();
    return all.where((s) {
      if (line != null && !s.lines.contains(line)) return false;
      return q.isEmpty || s.name.toLowerCase().contains(q);
    }).toList();
  }
}
