import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:clash_command/app/providers.dart';
import 'package:clash_command/app/theme/app_colors.dart';
import 'package:clash_command/domain/models/village.dart';
import 'package:clash_command/domain/services/town_hall_progress_service.dart';

/// Lists what is still missing or below max for the village's Town Hall.
class PendingScreen extends ConsumerWidget {
  const PendingScreen({super.key, required this.village});

  final Village village;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final th = village.townHallLevel;
    final levelsAsync = ref.watch(villageItemLevelsStreamProvider(village.id));

    return Scaffold(
      appBar: AppBar(title: Text(th == null ? 'Pending' : 'Pending at TH $th')),
      body: th == null
          ? const Center(child: Text('Set a Town Hall level for this village.'))
          : levelsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (levels) {
                final progress = TownHallProgressService.compute(th, levels);
                if (progress.items.isEmpty) {
                  return const Center(child: Text('Everything is maxed 🎉'));
                }
                final groups = <String, List<PendingItem>>{};
                for (final i in progress.items) {
                  groups.putIfAbsent(i.type, () => []).add(i);
                }
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      '${progress.items.length} items pending · '
                      '${progress.totalLevelsToGo} upgrade steps left',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Items you have not recorded count as not built.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    for (final g in groups.entries) ...[
                      Padding(
                        padding: const EdgeInsets.only(top: 16, bottom: 4),
                        child: Text(
                          g.key,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                      for (final i in g.value) _PendingTile(item: i),
                    ],
                  ],
                );
              },
            ),
    );
  }
}

class _PendingTile extends StatelessWidget {
  const _PendingTile({required this.item});

  final PendingItem item;

  @override
  Widget build(BuildContext context) {
    final parts = <String>[
      if (item.missing > 0) 'Not built: ${item.missing}',
      if (item.unitsBelowMax > 0)
        'Below Lv. ${item.maxLevel}: ${(item.belowMaxByLevel.entries.toList()..sort((a, b) => a.key.compareTo(b.key))).map((e) => 'Lv. ${e.key} ×${e.value}').join(', ')}',
    ];
    return Card(
      child: ListTile(
        dense: true,
        title: Text('${item.name}  ${item.built}/${item.allowed}'),
        subtitle: Text(parts.join(' · ')),
        trailing: Text('${item.levelsToGo}'),
      ),
    );
  }
}
