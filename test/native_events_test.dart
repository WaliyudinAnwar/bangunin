import 'dart:io';

import 'package:bangunin/analytics/analytics.dart';
import 'package:bangunin/data/native_events.dart';
import 'package:bangunin/domain/trigger.dart';
import 'package:flutter_test/flutter_test.dart';

class _Rec implements AnalyticsSink {
  final sent = <(String, Map<String, String>)>[];
  @override
  Future<void> send(String event, Map<String, String> params) async => sent.add((event, params));
}

void main() {
  test('events.jsonl jadi event analytics tanpa lokasi, lalu dikosongkan', () async {
    final dir = await Directory.systemTemp.createTemp('ev');
    File('${dir.path}/events.jsonl').writeAsStringSync([
      '{"triggerId":"a","type":"entered","reason":"enterAlarm","lat":-6.2,"lng":106.8,"at":"2026-12-14T17:40:00"}',
      '{"triggerId":"a","type":"fired","at":"2026-12-14T17:40:01"}',
      'rusak',
      '{"triggerId":"a","type":"stopped","reason":"42s","at":"2026-12-14T17:40:45"}',
      '',
    ].join('\n'));
    final sink = _Rec();
    final records = <Map<String, dynamic>>[];
    const t = Trigger(id: 'a', name: 'x', placeName: 'Jatinegara', lat: -6.215, lng: 106.87, radiusM: 1500);
    final n = await NativeEventImporter(
      dir: () async => dir,
      analytics: Analytics(consent: true, sink: sink),
      triggerById: (id) async => id == 'a' ? t : null,
      onRecord: (e) async => records.add(e),
    ).run();
    expect(n, 3);
    expect(records.length, 3);
    expect(sink.sent.map((e) => e.$1), ['alarm_fired', 'alarm_stopped']);
    expect(sink.sent[0].$2, {'radius_bucket': '1-2km', 'mode': 'enter', 'app_state': 'background'});
    expect(sink.sent[1].$2, {'seconds_to_stop': '42'});
    for (final e in sink.sent) {
      expect(e.$2.keys.any((k) => k.contains('lat') || k.contains('lng')), isFalse);
    }
    expect(File('${dir.path}/events.jsonl').existsSync(), isFalse);
    await dir.delete(recursive: true);
  });
}
