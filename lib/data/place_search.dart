import 'dart:convert';
import 'dart:io';

/// Satu hasil pencarian tempat.
class PlaceResult {
  const PlaceResult({required this.name, required this.subtitle, required this.lat, required this.lng});
  final String name;
  final String subtitle;
  final double lat;
  final double lng;
}

/// Pencarian tempat lewat Photon (komoot), geocoder gratis berbasis OpenStreetMap yang
/// mengizinkan pencarian sambil mengetik. Tanpa kunci API, tanpa biaya.
/// Dibatasi ke wilayah Indonesia dan diprioritaskan dekat Jakarta.
class PlaceSearch {
  PlaceSearch({HttpClient? client, this.endpoint = 'https://photon.komoot.io/api/'}) : _client = client ?? HttpClient();

  final HttpClient _client;
  final String endpoint;

  static const _bbox = '94.0,-11.5,141.5,6.5'; // Indonesia
  static const _biasLat = -6.2088;
  static const _biasLng = 106.8456;

  Uri buildUri(String query, {int limit = 6}) => Uri.parse(endpoint).replace(queryParameters: {
        'q': query.trim(),
        'limit': '$limit',
        'lat': '$_biasLat',
        'lon': '$_biasLng',
        'bbox': _bbox,
      });

  Future<List<PlaceResult>> search(String query) async {
    if (query.trim().length < 3) return const [];
    final req = await _client.getUrl(buildUri(query)).timeout(const Duration(seconds: 8));
    req.headers.set(HttpHeaders.userAgentHeader, 'Bangunin/1.0 (aplikasi alarm jarak)');
    final res = await req.close().timeout(const Duration(seconds: 8));
    if (res.statusCode != 200) throw HttpException('Photon ${res.statusCode}');
    final body = await res.transform(utf8.decoder).join();
    return parse(body);
  }

  /// Mengubah GeoJSON Photon menjadi daftar hasil. Hasil bernama sama dan berdekatan digabung.
  static List<PlaceResult> parse(String body) {
    final j = jsonDecode(body) as Map<String, dynamic>;
    final out = <PlaceResult>[];
    for (final f in (j['features'] as List? ?? const []).cast<Map<String, dynamic>>()) {
      final coords = ((f['geometry'] as Map?)?['coordinates'] as List?)?.cast<num>();
      final p = (f['properties'] as Map?)?.cast<String, dynamic>() ?? const {};
      if (coords == null || coords.length < 2) continue;
      final street = [p['street'], p['housenumber']].whereType<String>().join(' ');
      final name = (p['name'] as String?) ?? (street.isNotEmpty ? street : null);
      if (name == null) continue;
      final parts = <String>[
        if (p['name'] != null && street.isNotEmpty) street,
        for (final k in const ['district', 'city', 'county', 'state'])
          if (p[k] is String && p[k] != name) p[k] as String,
      ];
      final seen = <String>{};
      final subtitle = parts.where(seen.add).take(3).join(', ');
      final r = PlaceResult(name: name, subtitle: subtitle, lat: coords[1].toDouble(), lng: coords[0].toDouble());
      final dup = out.any((o) => o.name == r.name && (o.lat - r.lat).abs() < 0.002 && (o.lng - r.lng).abs() < 0.002);
      if (!dup) out.add(r);
    }
    return out;
  }
}
