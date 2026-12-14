import 'dart:async';

import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../analytics/analytics.dart';
import '../../app/providers.dart';
import '../../core/theme.dart';
import '../../data/krl_stations.dart';
import '../../data/place_search.dart';

/// Tujuan yang dipilih pengguna. source: krl, map, search, link.
class Destination {
  const Destination({required this.name, required this.lat, required this.lng, required this.source, this.subtitle, this.sourceUrl});
  final String name;
  final double lat;
  final double lng;
  final String source;
  final String? subtitle;
  final String? sourceUrl;
}

class DestinationScreen extends StatelessWidget {
  const DestinationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pilih tujuan'),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: AppColors.orangeLight,
            indicatorColor: Colors.white,
            labelStyle: TextStyle(fontFamily: 'PlusJakartaSans', fontWeight: FontWeight.w700, fontSize: 15),
            tabs: [Tab(text: 'Stasiun KRL'), Tab(text: 'Peta & cari')],
          ),
        ),
        body: const TabBarView(children: [_StationTab(), _MapTab()]),
      ),
    );
  }
}

class _StationTab extends ConsumerStatefulWidget {
  const _StationTab();
  @override
  ConsumerState<_StationTab> createState() => _StationTabState();
}

class _StationTabState extends ConsumerState<_StationTab> {
  String _query = '';
  String? _line;

  @override
  Widget build(BuildContext context) {
    final stations = ref.watch(krlStationsProvider);
    return stations.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Daftar stasiun gagal dimuat: $e')),
      data: (all) {
        final lines = {for (final s in all) ...s.lines}.toList()..sort();
        final results = KrlStations.search(all, _query, line: _line);
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              autofocus: false,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Cari stasiun, misal Jatinegara',
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.line)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.line)),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final l in [null, ...lines])
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(l ?? 'Semua'),
                        selected: _line == l,
                        selectedColor: AppColors.orangeLight,
                        onSelected: (_) => setState(() => _line = l),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14)),
              child: Column(
                children: [
                  if (results.isEmpty)
                    const Padding(padding: EdgeInsets.all(20), child: Text('Stasiun tidak ditemukan.')),
                  for (final s in results)
                    ListTile(
                      minTileHeight: 56,
                      leading: const Icon(Icons.radio_button_unchecked, color: AppColors.orange, size: 18),
                      title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(s.linesLabel),
                      onTap: () => Navigator.of(context).pop(
                        Destination(name: s.name, lat: s.lat, lng: s.lng, source: 'krl', subtitle: 'Jalur ${s.linesLabel}'),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text('Daftar stasiun tersimpan di HP, bisa dipakai tanpa internet.',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.inkMuted)),
          ],
        );
      },
    );
  }
}

class _MapTab extends ConsumerStatefulWidget {
  const _MapTab();
  @override
  ConsumerState<_MapTab> createState() => _MapTabState();
}

class _MapTabState extends ConsumerState<_MapTab> {
  final _map = MapController();
  final _query = TextEditingController();
  final _focus = FocusNode();
  final _search = PlaceSearch();
  Timer? _debounce;
  int _seq = 0;

  LatLng? _point;
  String _pointName = 'Titik di peta';
  String _pointSource = 'map';
  String? _pointSubtitle;

  bool _loading = false;
  String? _error;
  List<PlaceResult> _places = const [];

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _query.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onQuery(String q) {
    _debounce?.cancel();
    setState(() {
      _error = null;
      if (q.trim().length < 3) {
        _places = const [];
        _loading = false;
      }
    });
    if (q.trim().length < 3) return;
    // Jeda 600 ms agar tidak mengirim permintaan di setiap ketukan (adil untuk layanan gratis).
    _debounce = Timer(const Duration(milliseconds: 600), () => _runSearch(q));
  }

  Future<void> _runSearch(String q) async {
    final seq = ++_seq;
    setState(() => _loading = true);
    try {
      final r = await _search.search(q);
      if (!mounted || seq != _seq) return;
      setState(() {
        _places = r;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || seq != _seq) return;
      setState(() {
        _places = const [];
        _loading = false;
        _error = 'Pencarian tempat butuh internet. Stasiun KRL tetap bisa dicari.';
      });
    }
  }

  void _pick({required String name, required double lat, required double lng, required String source, String? subtitle}) {
    final p = LatLng(lat, lng);
    setState(() {
      _point = p;
      _pointName = name;
      _pointSource = source;
      _pointSubtitle = subtitle;
      _query.text = name;
    });
    _focus.unfocus();
    _map.move(p, 16);
    ref.read(analyticsProvider).track(AnalyticsEvent.placeSearchPicked, {'kind': source}).ignore();
  }

  void _clear() {
    _debounce?.cancel();
    _query.clear();
    setState(() {
      _places = const [];
      _error = null;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.text;
    final stations = q.trim().length >= 2
        ? KrlStations.search(ref.watch(krlStationsProvider).value ?? const [], q).take(4).toList()
        : const <KrlStation>[];
    final showResults = _focus.hasFocus && q.trim().length >= 2;

    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              FlutterMap(
                mapController: _map,
                options: MapOptions(
                  initialCenter: const LatLng(-6.2088, 106.8456),
                  initialZoom: 12,
                  onLongPress: (_, p) => _setManual(p),
                  onTap: (_, p) {
                    if (_focus.hasFocus) {
                      _focus.unfocus();
                      return;
                    }
                    _setManual(p);
                  },
                ),
                children: [
                  TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'id.bangunin.bangunin'),
                  if (_point != null)
                    MarkerLayer(markers: [
                      Marker(
                        point: _point!,
                        width: 40,
                        height: 40,
                        alignment: Alignment.topCenter,
                        child: const Icon(Icons.location_on, color: AppColors.orangeDark, size: 40),
                      ),
                    ]),
                ],
              ),
              Positioned(
                left: 12,
                right: 12,
                top: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Material(
                      elevation: 2,
                      borderRadius: BorderRadius.circular(12),
                      child: TextField(
                        controller: _query,
                        focusNode: _focus,
                        onChanged: _onQuery,
                        textInputAction: TextInputAction.search,
                        onSubmitted: (v) {
                          _debounce?.cancel();
                          if (v.trim().length >= 3) _runSearch(v);
                        },
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search, color: AppColors.orangeDark),
                          suffixIcon: q.isEmpty
                              ? null
                              : IconButton(tooltip: 'Hapus pencarian', icon: const Icon(Icons.close), onPressed: _clear),
                          hintText: 'Cari alamat, tempat, atau stasiun',
                          filled: true,
                          fillColor: AppColors.surface,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.line)),
                          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.line)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.orange, width: 2)),
                        ),
                      ),
                    ),
                    if (showResults) ...[
                      const SizedBox(height: 8),
                      _Results(
                        stations: stations,
                        places: _places,
                        loading: _loading,
                        error: _error,
                        queryLongEnough: q.trim().length >= 3,
                        onStation: (s) => _pick(name: s.name, lat: s.lat, lng: s.lng, source: 'krl', subtitle: 'Jalur ${s.linesLabel}'),
                        onPlace: (r) => _pick(name: r.name, lat: r.lat, lng: r.lng, source: 'search', subtitle: r.subtitle),
                      ),
                    ] else if (_point == null)
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: DecoratedBox(
                            decoration: BoxDecoration(color: Color(0xEEFFFFFF), borderRadius: BorderRadius.all(Radius.circular(8))),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              child: Text('Cari di atas, atau ketuk peta untuk menandai titik', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const Positioned(
                right: 8,
                bottom: 8,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(0xD9FFFFFF), borderRadius: BorderRadius.all(Radius.circular(4))),
                  child: Padding(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2), child: Text('© OpenStreetMap', style: TextStyle(fontSize: 10))),
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_point != null) ...[
                  Text(_pointName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  Text(
                    _pointSubtitle ?? '${_point!.latitude.toStringAsFixed(5)}, ${_point!.longitude.toStringAsFixed(5)}',
                    style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                ],
                FilledButton(
                  onPressed: _point == null
                      ? null
                      : () => Navigator.of(context).pop(Destination(
                            name: _pointName,
                            lat: _point!.latitude,
                            lng: _point!.longitude,
                            source: _pointSource,
                            subtitle: _pointSubtitle ?? '${_point!.latitude.toStringAsFixed(5)}, ${_point!.longitude.toStringAsFixed(5)}',
                          )),
                  child: const Text('Pakai titik ini'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _setManual(LatLng p) => setState(() {
        _point = p;
        _pointName = 'Titik di peta';
        _pointSource = 'map';
        _pointSubtitle = null;
      });
}

class _Results extends StatelessWidget {
  const _Results({
    required this.stations,
    required this.places,
    required this.loading,
    required this.error,
    required this.queryLongEnough,
    required this.onStation,
    required this.onPlace,
  });

  final List<KrlStation> stations;
  final List<PlaceResult> places;
  final bool loading;
  final String? error;
  final bool queryLongEnough;
  final ValueChanged<KrlStation> onStation;
  final ValueChanged<PlaceResult> onPlace;

  static const _head = TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.inkMuted, letterSpacing: 0.3);

  Widget _tile(IconData icon, String title, String sub, VoidCallback onTap) => ListTile(
        minTileHeight: 58,
        leading: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(color: AppColors.orangeLight, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: AppColors.orangeDark, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: sub.isEmpty ? null : Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis),
        onTap: onTap,
      );

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.5),
      child: Material(
        elevation: 2,
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: ListView(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          children: [
            if (stations.isNotEmpty) ...[
              const Padding(padding: EdgeInsets.fromLTRB(16, 12, 16, 4), child: Text('STASIUN KRL · TANPA INTERNET', style: _head)),
              for (final s in stations) _tile(Icons.train_outlined, s.name, 'Jalur ${s.linesLabel}', () => onStation(s)),
              const Divider(height: 1),
            ],
            const Padding(padding: EdgeInsets.fromLTRB(16, 12, 16, 4), child: Text('TEMPAT DAN ALAMAT', style: _head)),
            if (!queryLongEnough)
              const Padding(padding: EdgeInsets.fromLTRB(16, 4, 16, 12), child: Text('Ketik minimal 3 huruf.'))
            else if (loading)
              const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator()))
            else if (error != null)
              Padding(padding: const EdgeInsets.fromLTRB(16, 4, 16, 12), child: Text(error!))
            else if (places.isEmpty)
              const Padding(padding: EdgeInsets.fromLTRB(16, 4, 16, 12), child: Text('Tidak ada hasil. Coba nama lain, atau ketuk peta.'))
            else
              for (final r in places) _tile(Icons.place_outlined, r.name, r.subtitle, () => onPlace(r)),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 6, 16, 12),
              child: Text('Hasil tempat dari OpenStreetMap (Photon).', style: TextStyle(fontSize: 11, color: AppColors.inkMuted)),
            ),
          ],
        ),
      ),
    );
  }
}
