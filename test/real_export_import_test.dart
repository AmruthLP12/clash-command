import 'package:clash_command/features/import/domain/coc_village_json_parser.dart';
import 'package:flutter_test/flutter_test.dart';

/// Trimmed from a real in-game "Export village data" file (TH14 / BH9).
void main() {
  final export = {
    'tag': '#9LGQRQRV0',
    'timestamp': 1796723653,
    'buildings': [
      {'data': 1000001, 'lvl': 14, 'weapon': 1}, // Town Hall
      {'data': 1000009, 'lvl': 18, 'gear_up': 1},
      {'data': 1000021, 'lvl': 7, 'timer': 59573},
      {'data': 1000021, 'lvl': 7, 'timer': 252426},
      {'data': 1000027, 'lvl': 7, 'timer': 102239},
      {'data': 1000000, 'lvl': 11, 'cnt': 4}, // Army Camp (not Town Hall)
      {'data': 1000002, 'lvl': 15, 'cnt': 6},
      {'data': 1000002, 'lvl': 16, 'cnt': 1},
      {'data': 1000008, 'lvl': 17, 'cnt': 3},
      {'data': 1000009, 'lvl': 17, 'cnt': 7},
      {'data': 1000010, 'lvl': 14, 'cnt': 3},
      {'data': 1000010, 'lvl': 15, 'cnt': 322},
      {'data': 1000014, 'lvl': 10, 'cnt': 1},
    ],
    'traps': [
      {'data': 12000000, 'lvl': 8, 'cnt': 4},
      {'data': 12000016, 'lvl': 3, 'cnt': 1},
    ],
    'units': [
      {'data': 4000000, 'lvl': 9},
      {'data': 4000123, 'lvl': 1},
    ],
    'heroes': [
      {'data': 28000000, 'lvl': 78},
      {'data': 28000001, 'lvl': 84, 'timer': 360296},
      {'data': 28000006, 'lvl': 52},
    ],
    'equipment': [
      {'data': 90000000, 'lvl': 6},
    ],
    'buildings2': [
      {'data': 1000034, 'lvl': 9, 'cnt': 1}, // Builder Hall
      {'data': 1000033, 'lvl': 5, 'cnt': 80},
    ],
    'heroes2': [
      {'data': 28000003, 'lvl': 19, 'timer': 32815},
    ],
  };

  test(
    'real export: Town Hall, Builder Hall and grouped counts are correct',
    () {
      final p = const CocVillageJsonParser().parse(
        export,
        referenceNow: DateTime.utc(2026, 12, 8, 7, 0),
      );
      expect(p.detectedTownHallLevel, 14);
      expect(p.detectedBuilderHallLevel, 9);

      int qty(String name, int lvl) => p.homeLevels
          .where((l) => l.name == name && l.level == lvl)
          .fold(0, (a, l) => a + l.quantity);
      expect(qty('Army Camp', 11), 4);
      expect(qty('Archer Tower', 17), 7);
      expect(qty('Archer Tower', 18), 1);
      expect(qty('Cannon', 17), 3);
      expect(qty('Wall', 15), 322);
      expect(qty('Clan Castle', 10), 1);
      expect(qty('Barbarian King', 78), 1);
      expect(qty('Minion Prince', 52), 1);
      expect(
        p.builderLevels.any((l) => l.name == 'Walls' && l.quantity == 80),
        true,
      );

      final active = p.activeUpgrades.map((u) => u.name).toList()..sort();
      expect(active, [
        'Archer Queen',
        'Battle Machine',
        'Inferno Tower',
        'X-Bow',
        'X-Bow',
      ]);
      expect(p.unmappedItems.map((u) => u.dataId), [90000000]);
    },
  );
}
