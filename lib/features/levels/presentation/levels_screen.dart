import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:clash_command/app/providers.dart';
import 'package:clash_command/app/theme/app_colors.dart';
import 'package:clash_command/core/formatting/date_time_format.dart';
import 'package:clash_command/domain/models/level_item_type.dart';
import 'package:clash_command/domain/models/upgrade_category.dart';
import 'package:clash_command/domain/models/village.dart';
import 'package:clash_command/domain/models/village_item_level.dart';
import 'package:clash_command/features/levels/presentation/add_level_sheet.dart';
import 'package:clash_command/features/levels/presentation/pending_screen.dart';
import 'package:clash_command/features/villages/application/villages_notifier.dart';

class LevelsScreen extends ConsumerStatefulWidget {
  const LevelsScreen({super.key, this.initialVillageId, this.onHome});

  final String? initialVillageId;
  final VoidCallback? onHome;

  @override
  ConsumerState<LevelsScreen> createState() => _LevelsScreenState();
}

class _LevelsScreenState extends ConsumerState<LevelsScreen> {
  String? _selectedVillageId;
  UpgradeCategory? _selectedCategory;
  String? _selectedItemType;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedVillageId = widget.initialVillageId;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddLevel(BuildContext context, Village village) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => AddLevelSheet(
        village: village,
        initialCategory: _selectedCategory,
        initialItemType: _selectedItemType,
      ),
    );
  }

  void _showEditLevel(
    BuildContext context,
    Village village,
    VillageItemLevel item,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => AddLevelSheet(village: village, item: item),
    );
  }

  @override
  Widget build(BuildContext context) {
    final villagesAsync = ref.watch(villagesStreamProvider);

    return villagesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (villages) {
        if (villages.isEmpty) {
          return Scaffold(
            body: Center(
              child: Text(
                'No villages found. Create a village first.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
          );
        }

        if (_selectedVillageId == null ||
            !villages.any((v) => v.id == _selectedVillageId)) {
          _selectedVillageId = villages.first.id;
        }

        final selectedVillage = villages.firstWhere(
          (v) => v.id == _selectedVillageId,
          orElse: () => villages.first,
        );

        final levelsAsync = ref.watch(
          villageItemLevelsStreamProvider(selectedVillage.id),
        );

        return Scaffold(
          appBar: AppBar(
            leading: widget.onHome != null
                ? IconButton(
                    icon: const Icon(Icons.home_outlined),
                    tooltip: 'Dashboard',
                    onPressed: widget.onHome,
                  )
                : null,
            actions: [
              IconButton(
                icon: const Icon(Icons.checklist_rtl),
                tooltip: 'Pending for this Town Hall',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => PendingScreen(village: selectedVillage),
                  ),
                ),
              ),
            ],
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Village Levels'),
                Text(
                  selectedVillage.name,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          body: Column(
            children: [
              // Search input
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search items or types...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    isDense: true,
                  ),
                  onChanged: (val) =>
                      setState(() => _searchQuery = val.trim().toLowerCase()),
                ),
              ),

              // Category filters
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: Row(
                  children: [
                    FilterChip(
                      selected: _selectedCategory == null,
                      label: const Text('All categories'),
                      onSelected: (_) => setState(() {
                        _selectedCategory = null;
                        _selectedItemType = null;
                      }),
                    ),
                    const SizedBox(width: 8),
                    ...UpgradeCategory.values
                        .where(
                          (c) =>
                              c == c.primaryCategory &&
                              c != UpgradeCategory.other,
                        )
                        .map((cat) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: FilterChip(
                              selected: _selectedCategory == cat,
                              label: Text(cat.displayName),
                              onSelected: (_) => setState(() {
                                _selectedCategory = cat;
                                // Reconcile item type if needed
                                final valid = LevelItemType.typesForCategory(
                                  cat,
                                );
                                if (_selectedItemType != null &&
                                    !valid.contains(_selectedItemType)) {
                                  _selectedItemType = null;
                                }
                              }),
                            ),
                          );
                        }),
                  ],
                ),
              ),

              // Subcategory Item Type filters (when category or all is selected)
              Builder(
                builder: (context) {
                  final types = _selectedCategory != null
                      ? LevelItemType.typesForCategory(_selectedCategory!)
                      : const [
                          LevelItemType.buildings,
                          LevelItemType.defences,
                          LevelItemType.traps,
                          LevelItemType.heroes,
                          LevelItemType.heroPets,
                          LevelItemType.troops,
                          LevelItemType.spells,
                          LevelItemType.siegeMachines,
                        ];

                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    child: Row(
                      children: [
                        FilterChip(
                          selected: _selectedItemType == null,
                          label: const Text('All types'),
                          onSelected: (_) =>
                              setState(() => _selectedItemType = null),
                        ),
                        const SizedBox(width: 8),
                        ...types.map((type) {
                          final isSelected = _selectedItemType == type;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: FilterChip(
                              avatar: Icon(
                                LevelItemType.iconForType(type),
                                size: 14,
                                color: isSelected
                                    ? Colors.black
                                    : AppColors.textSecondary,
                              ),
                              selected: isSelected,
                              label: Text(type),
                              onSelected: (_) => setState(
                                () => _selectedItemType = isSelected
                                    ? null
                                    : type,
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  );
                },
              ),

              // Items list
              Expanded(
                child: levelsAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(child: Text('Error: $e')),
                  data: (items) {
                    var filtered = items;
                    if (_selectedCategory != null) {
                      filtered = filtered
                          .where((it) => it.category == _selectedCategory)
                          .toList();
                    }
                    if (_selectedItemType != null) {
                      filtered = filtered
                          .where(
                            (it) => it.effectiveItemType == _selectedItemType,
                          )
                          .toList();
                    }
                    if (_searchQuery.isNotEmpty) {
                      filtered = filtered.where((it) {
                        final matchName = it.itemName.toLowerCase().contains(
                          _searchQuery,
                        );
                        final matchType = it.effectiveItemType
                            .toLowerCase()
                            .contains(_searchQuery);
                        return matchName || matchType;
                      }).toList();
                    }

                    if (filtered.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.format_list_numbered_outlined,
                                size: 48,
                                color: AppColors.textMuted,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _selectedItemType != null ||
                                        _selectedCategory != null ||
                                        _searchQuery.isNotEmpty
                                    ? 'No matching tracked items'
                                    : 'No levels recorded yet',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _selectedItemType != null ||
                                        _selectedCategory != null ||
                                        _searchQuery.isNotEmpty
                                    ? 'Try adjusting your type filter or search query.'
                                    : 'Track your buildings, heroes, and troop research levels for this village.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textMuted,
                                ),
                              ),
                              const SizedBox(height: 16),
                              if (_selectedItemType != null ||
                                  _selectedCategory != null ||
                                  _searchQuery.isNotEmpty)
                                TextButton.icon(
                                  onPressed: () => setState(() {
                                    _selectedCategory = null;
                                    _selectedItemType = null;
                                    _searchQuery = '';
                                    _searchController.clear();
                                  }),
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('Reset filters'),
                                )
                              else
                                ElevatedButton.icon(
                                  onPressed: () =>
                                      _showAddLevel(context, selectedVillage),
                                  icon: const Icon(Icons.add),
                                  label: const Text('Record first item level'),
                                ),
                            ],
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return _LevelItemCard(
                          item: item,
                          onEdit: () =>
                              _showEditLevel(context, selectedVillage, item),
                          onDelete: () => ref
                              .read(villageItemLevelsDaoProvider)
                              .deleteItem(item.id),
                          onIncrement: () async {
                            final updated = item.copyWith(
                              currentLevel: item.currentLevel + 1,
                              updatedAtUtc: DateTime.now().toUtc(),
                            );
                            await ref
                                .read(villageItemLevelsDaoProvider)
                                .upsert(updated);
                          },
                          onDecrement: () async {
                            if (item.currentLevel > 1) {
                              final updated = item.copyWith(
                                currentLevel: item.currentLevel - 1,
                                updatedAtUtc: DateTime.now().toUtc(),
                              );
                              await ref
                                  .read(villageItemLevelsDaoProvider)
                                  .upsert(updated);
                            }
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _showAddLevel(context, selectedVillage),
            icon: const Icon(Icons.add),
            label: const Text('Track level'),
            backgroundColor: AppColors.accent,
            foregroundColor: Colors.black,
          ),
        );
      },
    );
  }
}

class _LevelItemCard extends ConsumerWidget {
  const _LevelItemCard({
    required this.item,
    required this.onEdit,
    required this.onDelete,
    required this.onIncrement,
    required this.onDecrement,
  });

  final VillageItemLevel item;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayPrefs = ref.watch(displayPreferencesProvider);
    final effectiveType = item.effectiveItemType;
    final typeIcon = LevelItemType.iconForType(effectiveType);
    final typeLabel = LevelItemType.conciseLabel(effectiveType);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onEdit,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              // Level Badge
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.accent.withValues(alpha: 0.3),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${item.currentLevel}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.accent,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Item details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            item.itemName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        if (item.quantity > 1) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.accent.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: AppColors.accent.withValues(alpha: 0.4),
                                width: 0.8,
                              ),
                            ),
                            child: Text(
                              '×${item.quantity}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppColors.accent,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        // Concise Type Pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                typeIcon,
                                size: 12,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                typeLabel,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          DateTimeFormat.shortDate(
                            item.updatedAtUtc,
                            displayPrefs.dateFormat,
                          ),
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

              // Increment / decrement inline controls
              IconButton(
                icon: const Icon(Icons.remove, size: 18),
                visualDensity: VisualDensity.compact,
                tooltip: 'Decrease level',
                onPressed: item.currentLevel > 1 ? onDecrement : null,
              ),
              IconButton(
                icon: const Icon(Icons.add, size: 18),
                visualDensity: VisualDensity.compact,
                tooltip: 'Increase level',
                onPressed: onIncrement,
              ),

              // Context menu (edit / delete)
              PopupMenuButton<String>(
                icon: Icon(
                  Icons.more_vert,
                  size: 18,
                  color: AppColors.textSecondary,
                ),
                color: AppColors.surfaceVariant,
                onSelected: (val) {
                  if (val == 'edit') {
                    onEdit();
                  } else if (val == 'delete') {
                    onDelete();
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit_outlined,
                          size: 16,
                          color: AppColors.accent,
                        ),
                        SizedBox(width: 8),
                        Text('Edit item'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline,
                          size: 16,
                          color: AppColors.error,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Delete record',
                          style: TextStyle(color: AppColors.error),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
