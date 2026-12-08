import 'package:clash_command/domain/catalog/builder_hall_limits.dart';
import 'package:clash_command/domain/catalog/town_hall_limits.dart';
import 'package:clash_command/domain/catalog/upgrade_catalog.dart';
import 'package:clash_command/domain/models/upgrade_category.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('known per-Town-Hall limits', () {
    expect(TownHallLimits.of('Archer Tower', 1), isNull);
    expect(TownHallLimits.of('Archer Tower', 18)!.count, 9);
    expect(TownHallLimits.of('Wall', 18)!.count, 325);
    expect(TownHallLimits.of('Wall', 18)!.maxLevel, 19);
    expect(TownHallLimits.of('Revenge Tower', 17), isNull);
    expect(TownHallLimits.of('Revenge Tower', 18)!.maxLevel, 2);
  });

  test('table overall max matches catalogue max for home items', () {
    for (final item in UpgradeCatalog.builtInItems) {
      if (item.category != UpgradeCategory.homeBuilder &&
          item.category != UpgradeCategory.homeLab) {
        continue;
      }
      final max = TownHallLimits.overallMaxLevel(item.name);
      if (max == null) continue;
      expect(item.maxLevel, max, reason: item.name);
    }
  });

  test('builder base table matches catalogue max levels', () {
    expect(BuilderHallLimits.of('Roaster', 5), isNull);
    expect(BuilderHallLimits.of('Walls', 10)!.count, 180);
    for (final item in UpgradeCatalog.builtInItems) {
      if (item.category != UpgradeCategory.builderBaseBuilder &&
          item.category != UpgradeCategory.builderBaseStarLab) {
        continue;
      }
      final max = BuilderHallLimits.overallMaxLevel(item.name);
      if (max == null) continue;
      expect(item.maxLevel, max, reason: item.name);
    }
  });
}
