import 'package:bangunin/data/place_search.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('URL dibatasi ke Indonesia dan dekat Jakarta', () {
    final u = PlaceSearch().buildUri(' pasar minggu ');
    expect(u.host, 'photon.komoot.io');
    expect(u.queryParameters['q'], 'pasar minggu');
    expect(u.queryParameters['bbox'], '94.0,-11.5,141.5,6.5');
    expect(u.queryParameters['lat'], '-6.2088');
  });

  test('GeoJSON Photon jadi hasil dengan alamat ringkas, duplikat digabung', () {
    const body = '''
{"features":[
 {"geometry":{"coordinates":[106.8445,-6.2843]},"properties":{"name":"Terminal Pasar Minggu","street":"Jalan Raya Ragunan","district":"Pasar Minggu","city":"Jakarta Selatan","state":"Daerah Khusus Ibukota Jakarta"}},
 {"geometry":{"coordinates":[106.8446,-6.2844]},"properties":{"name":"Terminal Pasar Minggu","city":"Jakarta Selatan"}},
 {"geometry":{"coordinates":[106.84,-6.29]},"properties":{"street":"Jalan Raya Pasar Minggu","city":"Jakarta Selatan"}},
 {"geometry":{"coordinates":[106.8]},"properties":{"name":"rusak"}},
 {"geometry":{"coordinates":[106.8,-6.2]},"properties":{}}
]}''';
    final r = PlaceSearch.parse(body);
    expect(r.map((e) => e.name), ['Terminal Pasar Minggu', 'Jalan Raya Pasar Minggu']);
    expect(r.first.subtitle, 'Jalan Raya Ragunan, Pasar Minggu, Jakarta Selatan');
    expect(r.first.lat, closeTo(-6.2843, 1e-6));
    expect(r[1].subtitle, 'Jakarta Selatan');
  });

  test('kueri pendek tidak memanggil jaringan', () async {
    expect(await PlaceSearch(endpoint: 'http://127.0.0.1:9/').search('ps'), isEmpty);
  });
}
