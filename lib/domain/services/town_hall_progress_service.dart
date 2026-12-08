import '../catalog/builder_hall_limits.dart';
import '../catalog/town_hall_limits.dart';
import '../models/upgrade_category.dart';
import '../models/village_item_level.dart';

/// What is still left to build or upgrade for one item at a Town Hall.
class PendingItem {
  const PendingItem({
    required this.name,
    required this.type,
    required this.allowed,
    required this.built,
    required this.maxLevel,
    required this.unitsBelowMax,
    required this.levelsToGo,
    required this.belowMaxByLevel,
  });

  final String name;
  final String type;

  /// Copies the Town Hall allows.
  final int allowed;

  /// Copies tracked in the village.
  final int built;
  final int maxLevel;

  /// Tracked copies whose level is under [maxLevel].
  final int unitsBelowMax;

  /// Upgrade steps left on tracked copies plus [maxLevel] steps for every
  /// copy that is not built/tracked yet.
  final int levelsToGo;

  /// Tracked copies under max, keyed by their current level.
  final Map<int, int> belowMaxByLevel;

  int get missing => allowed > built ? allowed - built : 0;
}

class TownHallProgress {
  const TownHallProgress(this.items);

  final List<PendingItem> items;

  int get totalLevelsToGo => items.fold(0, (a, i) => a + i.levelsToGo);
}

class TownHallProgressService {
  const TownHallProgressService._();

  /// Home-village items still pending at [townHall], given tracked [levels].
  ///
  /// Items already at the allowed count and max level are left out.
  static TownHallProgress compute(
    int townHall,
    Iterable<VillageItemLevel> levels,
  ) => _compute(
    townHall,
    levels,
    const {
      UpgradeCategory.homeBuilder,
      UpgradeCategory.homeLab,
      UpgradeCategory.homePetHouse,
    },
    TownHallLimits.itemsAt,
    TownHallLimits.of,
    TownHallLimits.typeOf,
  );

  /// Same as [compute] for the Builder Base at [builderHall].
  static TownHallProgress computeBuilderBase(
    int builderHall,
    Iterable<VillageItemLevel> levels,
  ) => _compute(
    builderHall,
    levels,
    const {
      UpgradeCategory.builderBaseBuilder,
      UpgradeCategory.builderBaseStarLab,
    },
    BuilderHallLimits.itemsAt,
    BuilderHallLimits.of,
    BuilderHallLimits.typeOf,
  );

  static TownHallProgress _compute(
    int hall,
    Iterable<VillageItemLevel> levels,
    Set<UpgradeCategory> categories,
    List<String> Function(int) itemsAt,
    TownHallLimit? Function(String, int) limitOf,
    String Function(String) typeOf,
  ) {
    final byName = <String, List<VillageItemLevel>>{};
    for (final l in levels) {
      if (!categories.contains(l.category.primaryCategory)) continue;
      byName.putIfAbsent(l.itemName.trim().toLowerCase(), () => []).add(l);
    }

    final out = <PendingItem>[];
    for (final name in itemsAt(hall)) {
      final limit = limitOf(name, hall)!;
      final rows = byName[name.toLowerCase()] ?? const [];
      var built = 0;
      var below = 0;
      var steps = 0;
      final byLevel = <int, int>{};
      for (final r in rows) {
        built += r.quantity;
        if (r.currentLevel < limit.maxLevel) {
          below += r.quantity;
          steps += (limit.maxLevel - r.currentLevel) * r.quantity;
          byLevel[r.currentLevel] = (byLevel[r.currentLevel] ?? 0) + r.quantity;
        }
      }
      final missing = limit.count > built ? limit.count - built : 0;
      steps += missing * limit.maxLevel;
      if (missing == 0 && below == 0) continue;
      out.add(
        PendingItem(
          name: name,
          type: typeOf(name),
          allowed: limit.count,
          built: built,
          maxLevel: limit.maxLevel,
          unitsBelowMax: below,
          levelsToGo: steps,
          belowMaxByLevel: byLevel,
        ),
      );
    }
    return TownHallProgress(out);
  }
}
