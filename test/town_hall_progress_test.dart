import 'package:clash_command/domain/models/upgrade_category.dart';
import 'package:clash_command/domain/models/village_item_level.dart';
import 'package:clash_command/domain/services/town_hall_progress_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final t = DateTime.utc(2026, 1, 1);
  VillageItemLevel row(String n, int lvl, int qty) => VillageItemLevel(
    id: '$n$lvl',
    villageId: 'v',
    category: UpgradeCategory.homeBuilder,
    itemName: n,
    currentLevel: lvl,
    quantity: qty,
    updatedAtUtc: t,
  );

  test('counts missing copies and levels below max', () {
    // TH18: 9 Archer Towers, max 21.
    final p = TownHallProgressService.compute(18, [
      row('Archer Tower', 21, 5),
      row('Archer Tower', 19, 2),
    ]);
    final at = p.items.firstWhere((i) => i.name == 'Archer Tower');
    expect(at.built, 7);
    expect(at.missing, 2);
    expect(at.unitsBelowMax, 2);
    expect(at.belowMaxByLevel, {19: 2});
    expect(at.levelsToGo, 2 * 2 + 2 * 21);
  });

  test('maxed and fully built items are left out', () {
    final p = TownHallProgressService.compute(1, [row('Cannon', 1, 1)]);
    expect(p.items.any((i) => i.name == 'Cannon'), false);
    expect(p.items.any((i) => i.name == 'Town Hall'), true);
  });

  test('untracked items count as fully pending', () {
    final p = TownHallProgressService.compute(5, const []);
    final wall = p.items.firstWhere((i) => i.name == 'Wall');
    expect(wall.missing, 100);
    expect(wall.levelsToGo, 100 * 5);
  });

  test('builder base counts only builder base rows', () {
    final bbRow = VillageItemLevel(
      id: 'bb',
      villageId: 'v',
      category: UpgradeCategory.builderBaseBuilder,
      itemName: 'Double Cannon',
      currentLevel: 10,
      quantity: 3,
      updatedAtUtc: t,
    );
    final p = TownHallProgressService.computeBuilderBase(10, [
      bbRow,
      row('Double Cannon', 1, 5), // home row must be ignored
    ]);
    expect(p.items.any((i) => i.name == 'Double Cannon'), false);
    expect(p.items.any((i) => i.name == 'Roaster'), true);
  });

  test('builder base troops are checked against the Builder Hall cap', () {
    final troop = VillageItemLevel(
      id: 'rb',
      villageId: 'v',
      category: UpgradeCategory.builderBaseStarLab,
      itemName: 'Raged Barbarian',
      currentLevel: 12,
      updatedAtUtc: t,
    );
    final p = TownHallProgressService.computeBuilderBase(7, [troop]);
    final rb = p.items.firstWhere((i) => i.name == 'Raged Barbarian');
    expect(rb.maxLevel, 14);
    expect(rb.levelsToGo, 2);
    // Electrofire Wizard is not available before BH10.
    expect(p.items.any((i) => i.name == 'Electrofire Wizard'), false);
  });

  test('home troops, spells and siege use the Town Hall cap', () {
    final barb = VillageItemLevel(
      id: 'b',
      villageId: 'v',
      category: UpgradeCategory.homeLab,
      itemName: 'Barbarian',
      currentLevel: 11,
      updatedAtUtc: t,
    );
    final p = TownHallProgressService.compute(18, [barb]);
    final b = p.items.firstWhere((i) => i.name == 'Barbarian');
    expect(b.maxLevel, 13);
    expect(b.levelsToGo, 2);
    expect(p.items.any((i) => i.name == 'Sky Wagon'), true);
    expect(
      TownHallProgressService.compute(
        10,
        [],
      ).items.any((i) => i.name == 'Sky Wagon'),
      false,
    );
  });
}
