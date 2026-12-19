// Membuat assets/data/krl_stations.json dari OpenStreetMap lewat Overpass API (gratis, ODbL).
// Jalankan di komputer biasa atau GitHub Actions:  dart run tool/fetch_krl_stations.dart
// Jalur tiap stasiun diambil dari relasi route=train dengan operator KAI Commuter.
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

const _endpoint = 'https://overpass-api.de/api/interpreter';
// Wilayah Jabodetabek + Banten (Rangkasbitung, Merak). Commuter Line di Jawa Timur/Jogja tidak ikut.
const _bbox = '-6.95,105.85,-5.85,107.40';
const _query = '''
[out:json][timeout:180];
(
  relation["route"="train"]["operator"~"KAI Commuter|Kereta Commuter Indonesia|KCI"]($_bbox);
  relation["route"="train"]["network"~"KRL|Commuter"]($_bbox);
)->.routes;
.routes out body;
node(r.routes)->.members;
.members out body;
node["railway"="station"]["station"!~"subway|light_rail|monorail"]($_bbox);
out body;
''';

const _knownLines = ['Bogor', 'Cikarang', 'Rangkasbitung', 'Tangerang', 'Tanjung Priok', 'Merak', 'Walahar', 'Jatiluhur'];

/// Nama jalur dari relasi OSM. Bagian sebelum ":" (mis. "Commuter Line Merak") diutamakan
/// daripada rute "dari → ke" agar Merak → Rangkasbitung tidak tercatat sebagai jalur Rangkasbitung.
String? _lineOf(Map<String, dynamic> tags) {
  final full = '${tags['name'] ?? ''} ${tags['ref'] ?? ''}'.replaceAll('Priuk', 'Priok');
  if (full.contains('Soekarno') || full.contains('Bandara')) return null; // kereta bandara, bukan KRL
  final prefix = full.split(':').first;
  for (final l in _knownLines) {
    if (prefix.contains(l)) return l;
  }
  if (full.contains('Nambo')) return 'Bogor';
  for (final l in _knownLines) {
    if (full.contains(l)) return l;
  }
  return null;
}

double _dist(num lat1, num lng1, num lat2, num lng2) {
  const k = 111320.0;
  final dx = (lng1 - lng2) * k * math.cos(lat1 * math.pi / 180);
  final dy = (lat1 - lat2) * k;
  return math.sqrt(dx * dx + dy * dy);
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

  final nodes = {for (final n in elements.where((e) => e['type'] == 'node')) n['id'] as int: n};

  // Titik berhenti tiap jalur (anggota relasi dengan peran stop/platform, atau node stasiun).
  final lineStops = <({String line, num lat, num lng, String name})>[];
  final routeNames = <String>{};
  for (final r in elements.where((e) => e['type'] == 'relation')) {
    final tags = (r['tags'] as Map).cast<String, dynamic>();
    routeNames.add('${tags['name']}');
    final line = _lineOf(tags);
    if (line == null) continue;
    for (final m in (r['members'] as List? ?? const []).cast<Map<String, dynamic>>()) {
      final role = '${m['role']}';
      if (m['type'] != 'node' || !(role.startsWith('stop') || role.startsWith('platform') || role.isEmpty)) continue;
      final n = nodes[m['ref']];
      if (n == null) continue;
      final nt = (n['tags'] as Map?)?.cast<String, dynamic>() ?? const {};
      if (role.isEmpty && nt['railway'] != 'station' && nt['public_transport'] != 'stop_position') continue;
      lineStops.add((line: line, lat: n['lat'] as num, lng: n['lon'] as num, name: _clean('${nt['name'] ?? ''}').replaceAll('Priuk', 'Priok')));
    }
  }
  stdout.writeln('Relasi jalur: ${routeNames.length} -> ${routeNames.toList()..sort()}');

  final byName = <String, Map<String, dynamic>>{};
  for (final n in elements.where((e) => e['type'] == 'node')) {
    final tags = (n['tags'] as Map?)?.cast<String, dynamic>() ?? const {};
    if (tags['railway'] != 'station') continue;
    final name = _clean('${tags['name'] ?? ''}').replaceAll('Priuk', 'Priok');
    if (name.isEmpty) continue;
    final lat = n['lat'] as num, lng = n['lon'] as num;
    final lines = <String>{
      for (final st in lineStops)
        if (_dist(lat, lng, st.lat, st.lng) < 120 || (st.name == name && _dist(lat, lng, st.lat, st.lng) < 1500)) st.line,
    };
    if (lines.isEmpty) continue; // bukan stasiun KRL (MRT/LRT, kereta bandara, atau jarak jauh saja)
    final entry = byName.putIfAbsent(name, () => {'name': name, 'lines': <String>{}, 'lat': lat, 'lng': lng});
    (entry['lines'] as Set<String>).addAll(lines);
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
  final perLine = <String, int>{};
  for (final st in stations) {
    for (final l in st['lines'] as List) {
      perLine[l as String] = (perLine[l] ?? 0) + 1;
    }
  }
  stdout.writeln('Per jalur: $perLine');
  final names = {for (final st in stations) st['name']};
  const mustHave = ['Bogor', 'Jakarta Kota', 'Jatinegara', 'Manggarai', 'Tanah Abang', 'Rangkasbitung', 'Tangerang', 'Cikarang', 'Tanjung Priok', 'Duri', 'Bekasi', 'Depok', 'Sudirman', 'Pasar Minggu'];
  final missing = mustHave.where((n) => !names.contains(n)).toList();
  stdout.writeln(missing.isEmpty ? 'Stasiun utama lengkap.' : 'STASIUN UTAMA HILANG: $missing');
  stdout.writeln('Semua nama: ${names.join(', ')}');
  if (missing.isNotEmpty || stations.length < 60) exitCode = 2;
  client.close();
}
