// Membuat assets/data/krl_stations.json dari OpenStreetMap lewat Overpass API (gratis, ODbL).
// Jalankan di komputer biasa atau GitHub Actions:  dart run tool/fetch_krl_stations.dart
// Jalur tiap stasiun diambil dari relasi route=train dengan operator KAI Commuter.
import 'dart:convert';
import 'dart:io';

const _endpoint = 'https://overpass-api.de/api/interpreter';
const _query = r'''
[out:json][timeout:120];
area["name"="Jawa"]["place"="island"]->.java;
(
  relation["route"="train"]["operator"~"KAI Commuter|Kereta Commuter Indonesia|KCI"](area.java);
)->.routes;
node(r.routes:"stop")->.stops;
.routes out tags;
.stops out body;
''';

String _lineOf(Map<String, dynamic> tags) {
  final name = '${tags['name'] ?? ''} ${tags['ref'] ?? ''}';
  for (final l in ['Bogor', 'Cikarang', 'Rangkasbitung', 'Tangerang', 'Tanjung Priok']) {
    if (name.contains(l)) return l;
  }
  return (tags['ref'] ?? tags['name'] ?? 'Lainnya').toString();
}

String _clean(String n) => n.replaceFirst(RegExp(r'^(Stasiun|Station)\s+', caseSensitive: false), '').trim();

Future<void> main() async {
  final client = HttpClient()..userAgent = 'bangunin-station-builder/1.0 (open-source; offline station list)';
  final req = await client.postUrl(Uri.parse(_endpoint));
  req.headers.contentType = ContentType('application', 'x-www-form-urlencoded');
  req.write('data=${Uri.encodeQueryComponent(_query)}');
  final res = await req.close();
  if (res.statusCode != 200) {
    stderr.writeln('Overpass menjawab ${res.statusCode}');
    exit(1);
  }
  final data = jsonDecode(await res.transform(utf8.decoder).join()) as Map<String, dynamic>;
  final elements = (data['elements'] as List).cast<Map<String, dynamic>>();

  final linesByNode = <int, Set<String>>{};
  for (final r in elements.where((e) => e['type'] == 'relation')) {
    final line = _lineOf((r['tags'] as Map).cast<String, dynamic>());
    for (final m in (r['members'] as List? ?? const []).cast<Map<String, dynamic>>()) {
      if (m['type'] == 'node' && '${m['role']}'.startsWith('stop')) {
        linesByNode.putIfAbsent(m['ref'] as int, () => {}).add(line);
      }
    }
  }

  final byName = <String, Map<String, dynamic>>{};
  for (final n in elements.where((e) => e['type'] == 'node')) {
    final tags = (n['tags'] as Map?)?.cast<String, dynamic>() ?? const {};
    final name = _clean('${tags['name'] ?? ''}');
    if (name.isEmpty) continue;
    final entry = byName.putIfAbsent(name, () => {'name': name, 'lines': <String>{}, 'lat': n['lat'], 'lng': n['lon']});
    (entry['lines'] as Set<String>).addAll(linesByNode[n['id']] ?? const {});
  }

  final stations = byName.values
      .map((s) => {...s, 'lines': (s['lines'] as Set<String>).toList()..sort()})
      .toList()
    ..sort((a, b) => (a['name'] as String).compareTo(b['name'] as String));

  final out = const JsonEncoder.withIndent('  ').convert({
    'source': 'OpenStreetMap via Overpass API, ${DateTime.now().toUtc().toIso8601String()}',
    'attribution': '© kontributor OpenStreetMap',
    'stations': stations,
  });
  File('assets/data/krl_stations.json').writeAsStringSync('$out\n');
  stdout.writeln('${stations.length} stasiun ditulis ke assets/data/krl_stations.json');
  client.close();
}
