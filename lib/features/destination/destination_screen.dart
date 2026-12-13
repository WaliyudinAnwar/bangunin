import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/theme.dart';
import '../../data/krl_stations.dart';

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
            tabs: [Tab(text: 'Stasiun KRL'), Tab(text: 'Peta')],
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

class _MapTab extends StatefulWidget {
  const _MapTab();
  @override
  State<_MapTab> createState() => _MapTabState();
}

class _MapTabState extends State<_MapTab> {
  LatLng? _point;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              FlutterMap(
                options: MapOptions(
                  initialCenter: const LatLng(-6.2088, 106.8456),
                  initialZoom: 12,
                  onLongPress: (_, p) => setState(() => _point = p),
                  onTap: (_, p) => setState(() => _point = p),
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
              const Positioned(
                left: 12,
                top: 12,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(0xEEFFFFFF), borderRadius: BorderRadius.all(Radius.circular(8))),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    child: Text('Ketuk peta untuk menandai titik', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  ),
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
            child: FilledButton(
              onPressed: _point == null
                  ? null
                  : () => Navigator.of(context).pop(Destination(
                        name: 'Titik di peta',
                        lat: _point!.latitude,
                        lng: _point!.longitude,
                        source: 'map',
                        subtitle: '${_point!.latitude.toStringAsFixed(5)}, ${_point!.longitude.toStringAsFixed(5)}',
                      )),
              child: const Text('Pakai titik ini'),
            ),
          ),
        ),
      ],
    );
  }
}
