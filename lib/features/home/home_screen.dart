import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../analytics/analytics.dart';
import '../../app/providers.dart';
import '../../core/format.dart';
import '../../core/theme.dart';
import '../../domain/radius.dart';
import '../../domain/trigger.dart';
import '../trigger_edit/trigger_edit_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final triggers = ref.watch(triggersProvider);
    final active = triggers.value?.where((t) => t.enabled).length ?? 0;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Bangunin', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
            Text('$active pemicu aktif', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.orangeLight)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => openTriggerEditor(context),
        backgroundColor: AppColors.orangeDark,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Pemicu baru', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: triggers.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Gagal memuat pemicu: $e')),
        data: (list) => list.isEmpty
            ? const _EmptyState()
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
                itemCount: list.length + 1,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, i) => i == 0
                    ? const Padding(
                        padding: EdgeInsets.only(left: 4, top: 4),
                        child: Text('Pemicu saya', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.inkMuted)),
                      )
                    : _TriggerCard(trigger: list[i - 1]),
              ),
      ),
    );
  }
}

class _TriggerCard extends ConsumerWidget {
  const _TriggerCard({required this.trigger});
  final Trigger trigger;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = trigger;
    final on = t.enabled;
    return Material(
      color: on ? AppColors.orangeLight : AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: on ? AppColors.orangeBorder : AppColors.line),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => openTriggerEditor(context, existing: t),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 2),
                        Text('Stasiun ${t.placeName}', style: const TextStyle(fontSize: 13, color: AppColors.inkMuted)),
                      ],
                    ),
                  ),
                  Switch(
                    value: on,
                    onChanged: (v) {
                      ref.read(triggerRepositoryProvider).setEnabled(t.id, v);
                      ref.read(analyticsProvider).track(AnalyticsEvent.triggerToggled, {'enabled': v}).ignore();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  _Chip('Radius ${formatDistance(t.radiusM)}'),
                  _Chip(formatSchedule(t)),
                  _Chip(t.mode == TriggerMode.staged ? 'Bertahap ${formatDistance(t.warnRadiusM ?? 3000)}' : 'Masuk radius'),
                  if (t.repeat == TriggerRepeat.once) const _Chip('Sekali jalan'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.line),
      ),
      child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(color: AppColors.orangeLight, shape: BoxShape.circle),
              child: const Icon(Icons.train_outlined, size: 56, color: AppColors.orangeDark),
            ),
            const SizedBox(height: 20),
            const Text('Belum ada pemicu', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text(
              'Buat pemicu pertama, misalnya alarm 1 km sebelum stasiun tujuan Anda.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: AppColors.inkMuted, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
