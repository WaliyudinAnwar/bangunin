import 'dart:convert';
import 'dart:io';

import 'package:bangunin/domain/rules.dart';
import 'package:bangunin/domain/trigger.dart';
import 'package:flutter_test/flutter_test.dart';

Trigger _fromCase(Map<String, dynamic> base, Map<String, dynamic> over) {
  final m = {...base, ...over};
  return Trigger(
    id: 't',
    name: 'Uji',
    placeName: 'Jatinegara',
    lat: -6.215,
    lng: 106.87028,
    enabled: m['enabled'] as bool,
    mode: TriggerMode.values.byName(m['mode'] as String),
    daysMask: m['daysMask'] as int,
    timeStartMin: m['timeStartMin'] as int?,
    timeEndMin: m['timeEndMin'] as int?,
    repeat: TriggerRepeat.values.byName(m['repeat'] as String),
    cooldownMin: m['cooldownMin'] as int,
    lastFiredAt: m['lastFiredAt'] == null ? null : DateTime.parse(m['lastFiredAt'] as String),
  );
}

void main() {
  final data = jsonDecode(File('test/fixtures/rule_cases.json').readAsStringSync()) as Map<String, dynamic>;
  final base = data['base'] as Map<String, dynamic>;
  for (final c in (data['cases'] as List).cast<Map<String, dynamic>>()) {
    test(c['name'], () {
      final t = _fromCase(base, c['trigger'] as Map<String, dynamic>);
      final d = evaluate(t, GeofenceEvent.values.byName(c['event'] as String), DateTime.parse(c['now'] as String));
      expect(d.toString(), c['expect']);
    });
  }
}
