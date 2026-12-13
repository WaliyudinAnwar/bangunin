import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../analytics/analytics.dart';
import '../../app/providers.dart';
import '../../core/format.dart';
import '../../core/theme.dart';
import '../../domain/radius.dart';
import '../../domain/trigger.dart';
import '../destination/destination_screen.dart';

Future<void> openTriggerEditor(BuildContext context, {Trigger? existing}) {
  return Navigator.of(context).push(MaterialPageRoute(builder: (_) => TriggerEditScreen(existing: existing)));
}

const _osmUserAgent = 'id.bangunin.bangunin';
const _builtinSounds = {
  'builtin:pagi': 'Kereta Pagi',
  'builtin:bel': 'Bel Stasiun',
  'builtin:lonceng': 'Lonceng Cerah',
  'builtin:klasik': 'Alarm Klasik',
  'builtin:getar': 'Getar saja',
};
const _cooldowns = {30: '30 menit', 60: '1 jam', 180: '3 jam', 1440: 'Sekali per hari'};

class TriggerEditScreen extends ConsumerStatefulWidget {
  const TriggerEditScreen({super.key, this.existing});
  final Trigger? existing;

  @override
  ConsumerState<TriggerEditScreen> createState() => _TriggerEditScreenState();
}

class _TriggerEditScreenState extends ConsumerState<TriggerEditScreen> {
  late Trigger _t;
  Destination? _dest;
  late final TextEditingController _name;
  late final TextEditingController _radiusText;
  final _map = MapController();
  DistanceUnit _unit = DistanceUnit.km;
  bool _radiusTyped = false;
  bool _radiusTextValid = true;

  bool get _isNew => widget.existing == null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _t = e ??
        Trigger(
          id: const Uuid().v4(),
          name: '',
          placeName: '',
          lat: 0,
          lng: 0,
          daysMask: Days.everyDay,
        );
    if (e != null) _dest = Destination(name: e.placeName, lat: e.lat, lng: e.lng, source: 'krl');
    _unit = _t.radiusM < 1000 ? DistanceUnit.m : DistanceUnit.km;
    _name = TextEditingController(text: _t.name);
    _radiusText = TextEditingController(text: radiusInputText(_t.radiusM, _unit));
  }

  @override
  void dispose() {
    _name.dispose();
    _radiusText.dispose();
    super.dispose();
  }

  void _setRadius(int meters, {bool fromText = false}) {
    setState(() {
      _t = _t.copyWith(radiusM: meters);
      _radiusTextValid = true;
      if (!fromText) {
        _unit = meters < 1000 ? DistanceUnit.m : DistanceUnit.km;
        _radiusText.text = radiusInputText(meters, _unit);
      }
    });
    _fitMap();
  }

  void _onRadiusTyped(String text) {
    final m = parseRadiusInput(text, _unit);
    if (m == null) {
      setState(() => _radiusTextValid = false);
      return;
    }
    _radiusTyped = true;
    _setRadius(m, fromText: true);
  }

  void _setUnit(DistanceUnit u) {
    setState(() {
      _unit = u;
      _radiusText.text = radiusInputText(_t.radiusM, u);
      _radiusTextValid = true;
    });
  }

  void _fitMap() {
    final d = _dest;
    if (d == null) return;
    // Zoom agar lingkaran terlihat utuh: kira-kira 2,5x radius selebar layar.
    final zoom = (16.5 - (_log2(_t.radiusM / 150))).clamp(8.0, 17.0);
    try {
      _map.move(LatLng(d.lat, d.lng), zoom);
    } catch (_) {
      // Peta belum dirender; posisi awal diambil dari initialCenter.
    }
  }

  static double _log2(double x) => x <= 0 ? 0 : math.log(x) / math.ln2;

  Future<void> _pickDestination() async {
    final d = await Navigator.of(context).push<Destination>(MaterialPageRoute(builder: (_) => const DestinationScreen()));
    if (d == null) return;
    setState(() {
      _dest = d;
      if (_name.text.trim().isEmpty) _name.text = 'Ke ${d.name}';
    });
    _fitMap();
  }

  String? _validate() {
    if (_name.text.trim().isEmpty) return 'Isi nama pemicu.';
    if (_dest == null) return 'Pilih tujuan dulu.';
    if (!_radiusTextValid) return 'Jarak harus berupa angka.';
    final issue = checkRadius(_t.radiusM);
    if (issue == RadiusIssue.tooSmall) return 'Jarak minimal ${formatDistance(RadiusLimits.minMeters)}.';
    if (issue == RadiusIssue.tooLarge) return 'Jarak maksimal ${formatDistance(RadiusLimits.maxMeters)}.';
    if (_t.daysMask == 0) return 'Pilih minimal satu hari.';
    if (_t.mode == TriggerMode.staged && (_t.warnRadiusM ?? 0) <= _t.radiusM) {
      return 'Jarak peringatan awal harus lebih jauh dari jarak alarm.';
    }
    return null;
  }

  Future<void> _testAlarm() async {
    final ok = await ref.read(nativeBridgeProvider).testAlarm(triggerId: _t.id, seconds: 5);
    ref.read(analyticsProvider).track(AnalyticsEvent.testAlarmUsed).ignore();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(ok
          ? 'Alarm uji berbunyi dalam 5 detik. Kunci layar untuk melihat tampilan layar penuh.'
          : 'Uji alarm belum tersedia di perangkat ini.'),
    ));
  }

  Future<void> _save() async {
    final error = _validate();
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    final d = _dest!;
    final t = _t.copyWith(name: _name.text.trim(), placeName: d.name, lat: d.lat, lng: d.lng);
    final isNew = await ref.read(triggerRepositoryProvider).byId(t.id) == null;
    await ref.read(triggerRepositoryProvider).save(t, placeSource: d.source, placeSourceUrl: d.sourceUrl);
    final a = ref.read(analyticsProvider);
    final bucket = radiusBucket(t.radiusM);
    if (isNew) {
      a.track(AnalyticsEvent.triggerCreated, {
        'radius_bucket': bucket,
        'mode': t.mode.name,
        'repeat': t.repeat.name,
        'dest_source': d.source,
        'days_kind': t.daysMask == Days.everyDay ? 'every_day' : t.daysMask == Days.monFri ? 'weekdays' : 'custom',
        'all_day': t.timeStartMin == null,
      }).ignore();
    } else {
      a.track(AnalyticsEvent.triggerEdited, {'radius_bucket': bucket, 'mode': t.mode.name, 'repeat': t.repeat.name}).ignore();
    }
    if (_radiusTyped) a.track(AnalyticsEvent.radiusTypedManually, {'radius_bucket': bucket, 'unit': _unit.name}).ignore();
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Hapus pemicu?'),
        content: Text('"${_t.name}" akan dihapus dan tidak dipantau lagi.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Hapus', style: TextStyle(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(triggerRepositoryProvider).delete(_t.id);
    ref.read(analyticsProvider).track(AnalyticsEvent.triggerDeleted).ignore();
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final issue = checkRadius(_t.radiusM);
    return Scaffold(
      appBar: AppBar(
        title: Text(_isNew ? 'Pemicu baru' : 'Ubah pemicu'),
        actions: [
          if (!_isNew) IconButton(tooltip: 'Hapus', onPressed: _delete, icon: const Icon(Icons.delete_outline)),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(height: 260, child: _buildMap()),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Section(children: [
                  TextField(
                    controller: _name,
                    maxLength: 40,
                    decoration: _input('Nama pemicu', hint: 'Misal: Pulang kantor'),
                    textCapitalization: TextCapitalization.sentences,
                  ),
                  _DestinationTile(dest: _dest, onTap: _pickDestination),
                ]),
                const SizedBox(height: 12),
                _Section(children: [
                  const _Label('Bunyikan alarm saat jarak ke tujuan'),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _radiusText,
                          onChanged: _onRadiusTyped,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.orangeDark),
                          decoration: _input(null).copyWith(
                            errorText: _radiusTextValid ? null : 'Masukkan angka',
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: issue == null ? AppColors.orangeBorder : AppColors.danger, width: 2),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        height: 60,
                        child: SegmentedButton<DistanceUnit>(
                          showSelectedIcon: false,
                          segments: const [
                            ButtonSegment(value: DistanceUnit.m, label: Text('m')),
                            ButtonSegment(value: DistanceUnit.km, label: Text('km')),
                          ],
                          selected: {_unit},
                          onSelectionChanged: (s) => _setUnit(s.first),
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    min: 200,
                    max: 10000,
                    divisions: 98,
                    value: _t.radiusM.clamp(200, 10000).toDouble(),
                    label: formatDistance(_t.radiusM),
                    onChanged: (v) => _setRadius(v.round()),
                  ),
                  Row(
                    children: [
                      for (final m in RadiusLimits.presets)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: _Pill(label: formatDistance(m), selected: _t.radiusM == m, onTap: () => _setRadius(m)),
                          ),
                        ),
                    ],
                  ),
                  if (issue != null) _Warning(_radiusWarning(issue)),
                  const _Help('Ketik angka sendiri, dari 100 m sampai 50 km, atau geser slider. '
                      'Untuk KRL, 1–1,5 km memberi waktu sekitar 1–2 menit untuk bersiap.'),
                ]),
                const SizedBox(height: 12),
                _Section(children: [
                  const _Label('Cara memicu'),
                  SegmentedButton<TriggerMode>(
                    showSelectedIcon: false,
                    segments: const [
                      ButtonSegment(value: TriggerMode.enter, label: Text('Masuk radius')),
                      ButtonSegment(value: TriggerMode.staged, label: Text('Bertahap')),
                    ],
                    selected: {_t.mode},
                    onSelectionChanged: (s) => setState(() {
                      final mode = s.first;
                      _t = _t.copyWith(
                        mode: mode,
                        warnRadiusM: mode == TriggerMode.staged ? (_t.warnRadiusM ?? (_t.radiusM * 3).clamp(1000, 50000)) : null,
                      );
                    }),
                  ),
                  if (_t.mode == TriggerMode.staged)
                    _WarnRadiusPicker(
                      alarmM: _t.radiusM,
                      value: _t.warnRadiusM ?? 3000,
                      onChanged: (v) => setState(() => _t = _t.copyWith(warnRadiusM: v)),
                    )
                  else
                    const _Help('Alarm berbunyi sekali saat HP masuk lingkaran.'),
                ]),
                const SizedBox(height: 12),
                _Section(children: [
                  const _Label('Hari aktif'),
                  _DayPicker(mask: _t.daysMask, onChanged: (m) => setState(() => _t = _t.copyWith(daysMask: m))),
                  const Divider(height: 24),
                  _TimeWindow(
                    start: _t.timeStartMin,
                    end: _t.timeEndMin,
                    onChanged: (s, e) => setState(() => _t = _t.copyWith(timeStartMin: () => s, timeEndMin: () => e)),
                  ),
                  const Divider(height: 24),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Ulangi setiap hari aktif', style: TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: const Text('Mati = sekali jalan, lalu nonaktif'),
                    value: _t.repeat == TriggerRepeat.repeat,
                    onChanged: (v) => setState(() => _t = _t.copyWith(repeat: v ? TriggerRepeat.repeat : TriggerRepeat.once)),
                  ),
                  if (_t.repeat == TriggerRepeat.repeat)
                    DropdownButtonFormField<int>(
                      initialValue: _cooldowns.containsKey(_t.cooldownMin) ? _t.cooldownMin : 1440,
                      decoration: _input('Jeda minimal antar-alarm'),
                      items: [for (final e in _cooldowns.entries) DropdownMenuItem(value: e.key, child: Text(e.value))],
                      onChanged: (v) => setState(() => _t = _t.copyWith(cooldownMin: v)),
                    ),
                ]),
                const SizedBox(height: 12),
                _Section(children: [
                  DropdownButtonFormField<String>(
                    initialValue: _builtinSounds.containsKey(_t.soundId) ? _t.soundId : 'builtin:pagi',
                    decoration: _input('Suara'),
                    items: [for (final e in _builtinSounds.entries) DropdownMenuItem(value: e.key, child: Text(e.value))],
                    onChanged: (v) => setState(() => _t = _t.copyWith(soundId: v)),
                  ),
                  const _Help('Lagu dari file sendiri ditambahkan di Milestone 3.'),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Getar', style: TextStyle(fontWeight: FontWeight.w600)),
                    value: _t.vibrate,
                    onChanged: (v) => setState(() => _t = _t.copyWith(vibrate: v)),
                  ),
                  const _Label('Tunda (snooze)'),
                  Row(
                    children: [
                      for (final m in const [0, 1, 3, 5])
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: _Pill(
                              label: m == 0 ? 'Mati' : '$m mnt',
                              selected: _t.snoozeMin == m,
                              onTap: () => setState(() => _t = _t.copyWith(snoozeMin: m)),
                            ),
                          ),
                        ),
                    ],
                  ),
                ]),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _testAlarm,
                        child: const Text('Uji alarm'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: FilledButton(onPressed: _save, child: const Text('Simpan'))),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _radiusWarning(RadiusIssue i) => switch (i) {
        RadiusIssue.tooSmall => 'Minimal 100 m.',
        RadiusIssue.belowReliable => 'Di bawah 200 m alarm bisa terlambat atau tidak berbunyi, terutama di iPhone.',
        RadiusIssue.tooLarge => 'Maksimal 50 km.',
      };

  Widget _buildMap() {
    final d = _dest;
    final center = d == null ? const LatLng(-6.2088, 106.8456) : LatLng(d.lat, d.lng);
    return Stack(
      children: [
        FlutterMap(
          mapController: _map,
          options: MapOptions(initialCenter: center, initialZoom: d == null ? 11 : 14),
          children: [
            TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: _osmUserAgent),
            if (d != null) ...[
              CircleLayer(circles: [
                CircleMarker(
                  point: center,
                  radius: _t.radiusM.toDouble(),
                  useRadiusInMeter: true,
                  color: AppColors.orange.withValues(alpha: 0.16),
                  borderColor: AppColors.orange,
                  borderStrokeWidth: 2.5,
                ),
              ]),
              MarkerLayer(markers: [
                Marker(
                  point: center,
                  width: 40,
                  height: 40,
                  alignment: Alignment.topCenter,
                  child: const Icon(Icons.location_on, color: AppColors.orangeDark, size: 40),
                ),
              ]),
            ],
          ],
        ),
        const Positioned(
          right: 8,
          bottom: 8,
          child: DecoratedBox(
            decoration: BoxDecoration(color: Color(0xD9FFFFFF), borderRadius: BorderRadius.all(Radius.circular(4))),
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2), child: Text('© OpenStreetMap', style: TextStyle(fontSize: 10))),
          ),
        ),
        if (d == null)
          const Positioned.fill(
            child: IgnorePointer(
              child: Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(0xEEFFFFFF), borderRadius: BorderRadius.all(Radius.circular(10))),
                  child: Padding(padding: EdgeInsets.all(10), child: Text('Pilih tujuan untuk melihat radius', style: TextStyle(fontWeight: FontWeight.w600))),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

InputDecoration _input(String? label, {String? hint}) => InputDecoration(
      labelText: label,
      hintText: hint,
      counterText: '',
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.line)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.line)),
    );

class _Section extends StatelessWidget {
  const _Section({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [for (var i = 0; i < children.length; i++) ...[if (i > 0) const SizedBox(height: 12), children[i]]],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;
  @override
  Widget build(BuildContext context) =>
      Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.inkMuted));
}

class _Help extends StatelessWidget {
  const _Help(this.text);
  final String text;
  @override
  Widget build(BuildContext context) =>
      Text(text, style: const TextStyle(fontSize: 12, color: AppColors.inkMuted, height: 1.5));
}

class _Warning extends StatelessWidget {
  const _Warning(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(color: const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(8)),
        child: Text(text, style: const TextStyle(fontSize: 12, color: Color(0xFFB91C1C), height: 1.5)),
      );
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.orangeDark : AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: selected ? AppColors.orangeDark : AppColors.line),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: SizedBox(
          height: 40,
          child: Center(
            child: Text(label,
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: selected ? Colors.white : AppColors.ink)),
          ),
        ),
      ),
    );
  }
}

class _DestinationTile extends StatelessWidget {
  const _DestinationTile({required this.dest, required this.onTap});
  final Destination? dest;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = dest;
    return Material(
      color: d == null ? AppColors.cream : AppColors.orangeLight,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: AppColors.orangeBorder)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              const Icon(Icons.location_on_outlined, color: AppColors.orangeDark),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Tujuan', style: TextStyle(fontSize: 12, color: AppColors.inkMuted)),
                    Text(d == null ? 'Pilih stasiun atau titik di peta' : d.name,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                    if (d?.subtitle != null) Text(d!.subtitle!, style: const TextStyle(fontSize: 12, color: AppColors.inkMuted)),
                  ],
                ),
              ),
              Text(d == null ? 'Pilih' : 'Ganti', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.orangeDark)),
            ],
          ),
        ),
      ),
    );
  }
}

class _WarnRadiusPicker extends StatelessWidget {
  const _WarnRadiusPicker({required this.alarmM, required this.value, required this.onChanged});
  final int alarmM;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final options = {for (final m in [2000, 3000, 5000, 10000, alarmM * 2, alarmM * 3]) if (m > alarmM && m <= 50000) m}.toList()..sort();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Notifikasi biasa di ${formatDistance(value)}, lalu alarm penuh di ${formatDistance(alarmM)}.',
            style: const TextStyle(fontSize: 13, height: 1.5)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final m in options)
              ChoiceChip(
                label: Text(formatDistance(m)),
                selected: value == m,
                selectedColor: AppColors.orangeLight,
                onSelected: (_) => onChanged(m),
              ),
          ],
        ),
      ],
    );
  }
}

class _DayPicker extends StatelessWidget {
  const _DayPicker({required this.mask, required this.onChanged});
  final int mask;
  final ValueChanged<int> onChanged;
  static const _short = ['S', 'S', 'R', 'K', 'J', 'S', 'M'];
  static const _full = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var i = 0; i < 7; i++)
          Semantics(
            label: _full[i],
            selected: mask & (1 << i) != 0,
            button: true,
            child: InkResponse(
              onTap: () => onChanged(mask ^ (1 << i)),
              radius: 24,
              child: Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: mask & (1 << i) != 0 ? AppColors.orangeDark : AppColors.surface,
                  border: Border.all(color: mask & (1 << i) != 0 ? AppColors.orangeDark : AppColors.line),
                ),
                child: Text(_short[i],
                    style: TextStyle(fontWeight: FontWeight.w700, color: mask & (1 << i) != 0 ? Colors.white : AppColors.ink)),
              ),
            ),
          ),
      ],
    );
  }
}

class _TimeWindow extends StatelessWidget {
  const _TimeWindow({required this.start, required this.end, required this.onChanged});
  final int? start;
  final int? end;
  final void Function(int? start, int? end) onChanged;

  Future<int?> _pick(BuildContext context, int initial) async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: initial ~/ 60, minute: initial % 60),
      builder: (c, child) => MediaQuery(data: MediaQuery.of(c).copyWith(alwaysUse24HourFormat: true), child: child!),
    );
    return t == null ? null : t.hour * 60 + t.minute;
  }

  @override
  Widget build(BuildContext context) {
    final allDay = start == null || end == null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Sepanjang hari', style: TextStyle(fontWeight: FontWeight.w600)),
          value: allDay,
          onChanged: (v) => v ? onChanged(null, null) : onChanged(960, 1200),
        ),
        if (!allDay)
          Row(
            children: [
              const Expanded(child: Text('Jam aktif', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600))),
              OutlinedButton(
                style: OutlinedButton.styleFrom(minimumSize: const Size(80, 44), side: const BorderSide(color: AppColors.line)),
                onPressed: () async {
                  final v = await _pick(context, start!);
                  if (v != null) onChanged(v, end);
                },
                child: Text(formatMinutes(start!), style: const TextStyle(color: AppColors.ink)),
              ),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('–')),
              OutlinedButton(
                style: OutlinedButton.styleFrom(minimumSize: const Size(80, 44), side: const BorderSide(color: AppColors.line)),
                onPressed: () async {
                  final v = await _pick(context, end!);
                  if (v != null) onChanged(start, v);
                },
                child: Text(formatMinutes(end!), style: const TextStyle(color: AppColors.ink)),
              ),
            ],
          ),
      ],
    );
  }
}
