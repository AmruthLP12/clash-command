import 'package:clash_command/database/app_database.dart';
import 'package:clash_command/database/daos/history_events_dao.dart';
import 'package:clash_command/database/daos/upgrades_dao.dart';
import 'package:clash_command/database/daos/village_imports_dao.dart';
import 'package:clash_command/database/daos/village_item_levels_dao.dart';
import 'package:clash_command/database/daos/villages_dao.dart';
import 'package:clash_command/domain/models/upgrade_category.dart';
import 'package:clash_command/domain/models/village.dart';
import 'package:clash_command/domain/models/village_item_level.dart';
import 'package:clash_command/features/import/application/coc_village_import_service.dart';
import 'package:clash_command/features/import/domain/coc_village_json_parser.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late VillagesDao villages;
  late VillageItemLevelsDao levels;
  late UpgradesDao upgrades;
  late CocVillageImportService svc;
  final t = DateTime.utc(2026, 11, 1);
  const at = UpgradeCategory.homeBuilder;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    villages = VillagesDao(db);
    levels = VillageItemLevelsDao(db);
    upgrades = UpgradesDao(db);
    svc = CocVillageImportService(
      db: db,
      villagesDao: villages,
      levelsDao: levels,
      upgradesDao: upgrades,
      importsDao: VillageImportsDao(db),
      historyEventsDao: HistoryEventsDao(db),
    );
    await villages.upsert(
      Village(
        id: 'v',
        name: 'x',
        townHallLevel: 14,
        builderCapacity: 6,
        createdAtUtc: t,
        updatedAtUtc: t,
      ),
    );
  });

  tearDown(() => db.close());

  VillageItemLevel row(int level, int qty) => VillageItemLevel(
    id: 'r$level',
    villageId: 'v',
    category: at,
    itemName: 'Archer Tower',
    currentLevel: level,
    quantity: qty,
    updatedAtUtc: t,
  );

  final snapshot = {
    'tag': '#ABC',
    'timestamp': 1793538499,
    'buildings': [
      {'data': 1000005, 'lvl': 18, 'cnt': 3},
      {'data': 1000005, 'lvl': 17, 'cnt': 1, 'timer': 90000},
      {'data': 1000005, 'lvl': 17, 'cnt': 1, 'timer': 80000},
    ],
  };
  final ref = DateTime.utc(2026, 11, 1);

  test(
    'importing twice in merge mode succeeds and does not double counts',
    () async {
      final p = const CocVillageJsonParser().parse(snapshot, referenceNow: ref);
      final v = (await villages.findById('v'))!;
      for (var i = 0; i < 2; i++) {
        final r = await svc.executeImport(
          village: v,
          preview: p,
          mode: 'merge',
        );
        expect(r.success, true, reason: r.errorMessage);
      }
      final rows = await levels.findAllByItem('v', at, 'Archer Tower');
      expect(rows.fold<int>(0, (a, r) => a + r.quantity), 5);
      expect((await upgrades.getActiveForVillage('v')).length, 2);
    },
  );

  test('merge import drops stale levels of the same item', () async {
    await levels.upsert(row(10, 4));
    final p = const CocVillageJsonParser().parse(snapshot, referenceNow: ref);
    await svc.executeImport(
      village: (await villages.findById('v'))!,
      preview: p,
      mode: 'merge',
    );
    final rows = await levels.findAllByItem('v', at, 'Archer Tower');
    expect(rows.any((r) => r.currentLevel == 10), false);
  });

  test('expired timer raises the imported level by one', () {
    final p = const CocVillageJsonParser().parse({
      'tag': '#A',
      'timestamp': 1793538499,
      'buildings': [
        {'data': 1000005, 'lvl': 17, 'timer': 10},
      ],
    }, referenceNow: DateTime.utc(2026, 11, 3));
    expect(p.homeLevels.single.level, 18);
    expect(p.activeUpgrades, isEmpty);
  });

  test(
    'completing one upgrade moves a single building between levels',
    () async {
      await levels.upsert(row(17, 3));
      await levels.upsert(row(18, 2));
      final ok = await levels.applyUpgradeCompletion(
        villageId: 'v',
        category: at,
        itemName: 'Archer Tower',
        fromLevel: 17,
        toLevel: 18,
      );
      expect(ok, true);
      final rows = await levels.findAllByItem('v', at, 'Archer Tower');
      expect(
        {for (final r in rows) r.currentLevel: r.quantity},
        {17: 2, 18: 3},
      );
    },
  );

  test('manual add of same level increments quantity', () async {
    await levels.addToLevel(row(18, 2));
    await levels.addToLevel(row(18, 3).copyWith(id: 'other'));
    final rows = await levels.findAllByItem('v', at, 'Archer Tower');
    expect(rows.single.quantity, 5);
  });
}
