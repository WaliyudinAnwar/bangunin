import 'package:bangunin/analytics/analytics.dart';
import 'package:flutter_test/flutter_test.dart';

class _Recorder implements AnalyticsSink {
  final sent = <(String, Map<String, String>)>[];
  @override
  Future<void> send(String event, Map<String, String> params) async => sent.add((event, params));
}

void main() {
  test('tanpa persetujuan tidak ada yang terkirim', () async {
    final r = _Recorder();
    await Analytics(consent: false, sink: r).track(AnalyticsEvent.appOpened);
    expect(r.sent, isEmpty);
  });

  test('parameter di luar daftar dibuang, termasuk lokasi dan nama', () async {
    final r = _Recorder();
    final dropped = <String>[];
    final a = Analytics(consent: true, sink: r, onDropped: (_, p) => dropped.add(p));
    await a.track(AnalyticsEvent.triggerCreated, {
      'radius_bucket': radiusBucket(1000),
      'mode': 'enter',
      'lat': -6.215,
      'lng': 106.87,
      'place_name': 'Jatinegara',
      'name': 'Pulang kantor',
    });
    expect(r.sent.single.$1, 'trigger_created');
    expect(r.sent.single.$2, {'radius_bucket': '1-2km', 'mode': 'enter'});
    expect(dropped, containsAll(['lat', 'lng', 'place_name', 'name']));
  });

  test('tidak ada event yang mengizinkan parameter lokasi', () {
    const forbidden = {'lat', 'lng', 'latitude', 'longitude', 'place_name', 'name', 'radius_m', 'address', 'url'};
    for (final e in AnalyticsEvent.values) {
      expect(e.allowedParams.intersection(forbidden), isEmpty, reason: e.name);
    }
  });

  test('kelompok jarak', () {
    expect(radiusBucket(150), '<200m');
    expect(radiusBucket(999), '500m-1km');
    expect(radiusBucket(10000), '5-10km');
    expect(radiusBucket(25000), '>10km');
  });

  test('nama event snake_case', () {
    expect(AnalyticsEvent.alarmFired.wireName, 'alarm_fired');
    expect(AnalyticsEvent.destinationLinkFailed.wireName, 'destination_link_failed');
  });

  test('gagal kirim tidak melempar error', () async {
    final a = Analytics(consent: true, sink: _Throwing());
    await a.track(AnalyticsEvent.appOpened);
  });
}

class _Throwing implements AnalyticsSink {
  @override
  Future<void> send(String event, Map<String, String> params) => Future.error(StateError('offline'));
}
