import 'package:clash_command/domain/models/level_item_type.dart';
import 'package:clash_command/domain/models/upgrade_category.dart';
import 'package:clash_command/domain/models/village_realm.dart';

/// Descriptor for a Clash of Clans game item identified by its numeric `data` ID.
class CocItemMapping {
  const CocItemMapping({
    required this.dataId,
    required this.name,
    required this.category,
    required this.itemType,
    required this.realm,
    this.maxLevel,
    this.isWall = false,
  });

  /// Home Village item.
  const CocItemMapping.home(
    this.dataId,
    this.name,
    this.itemType, {
    this.category = UpgradeCategory.homeBuilder,
    this.maxLevel,
    this.isWall = false,
  }) : realm = VillageRealm.homeVillage;

  /// Builder Base item.
  const CocItemMapping.builder(
    this.dataId,
    this.name,
    this.itemType, {
    this.category = UpgradeCategory.builderBaseBuilder,
    this.maxLevel,
    this.isWall = false,
  }) : realm = VillageRealm.builderBase;

  final int dataId;
  final String name;
  final UpgradeCategory category;
  final String itemType;
  final VillageRealm realm;
  final int? maxLevel;
  final bool isWall;
}

/// Maps the numeric `data` ids of the in-game "Export village data" JSON to
/// item names. Ids come from the community mapping at
/// github.com/cruzlxyz/ClashOfClans (mapping.json) and were checked against a
/// real export. Equipment (90000000 series), super troops and decorations are
/// not mapped and show up as unmapped items on import.
class CocDataIdCatalog {
  const CocDataIdCatalog._();

  static final Map<int, CocItemMapping> _mappings = {
    for (final m in _items) m.dataId: m,
  };

  static const List<CocItemMapping> _items = [
    CocItemMapping.home(
      1000000,
      'Army Camp',
      LevelItemType.buildings,
      maxLevel: 14,
    ),
    CocItemMapping.home(
      1000001,
      'Town Hall',
      LevelItemType.buildings,
      maxLevel: 18,
    ),
    CocItemMapping.home(
      1000002,
      'Elixir Collector',
      LevelItemType.buildings,
      maxLevel: 17,
    ),
    CocItemMapping.home(
      1000003,
      'Elixir Storage',
      LevelItemType.buildings,
      maxLevel: 19,
    ),
    CocItemMapping.home(
      1000004,
      'Gold Mine',
      LevelItemType.buildings,
      maxLevel: 17,
    ),
    CocItemMapping.home(
      1000005,
      'Gold Storage',
      LevelItemType.buildings,
      maxLevel: 19,
    ),
    CocItemMapping.home(
      1000006,
      'Barracks',
      LevelItemType.buildings,
      maxLevel: 19,
    ),
    CocItemMapping.home(
      1000007,
      'Laboratory',
      LevelItemType.buildings,
      maxLevel: 16,
    ),
    CocItemMapping.home(
      1000008,
      'Cannon',
      LevelItemType.defences,
      maxLevel: 21,
    ),
    CocItemMapping.home(
      1000009,
      'Archer Tower',
      LevelItemType.defences,
      maxLevel: 21,
    ),
    CocItemMapping.home(
      1000010,
      'Wall',
      LevelItemType.defences,
      maxLevel: 19,
      isWall: true,
    ),
    CocItemMapping.home(
      1000011,
      'Wizard Tower',
      LevelItemType.defences,
      maxLevel: 17,
    ),
    CocItemMapping.home(
      1000012,
      'Air Defense',
      LevelItemType.defences,
      maxLevel: 16,
    ),
    CocItemMapping.home(
      1000013,
      'Mortar',
      LevelItemType.defences,
      maxLevel: 18,
    ),
    CocItemMapping.home(
      1000014,
      'Clan Castle',
      LevelItemType.buildings,
      maxLevel: 14,
    ),
    CocItemMapping.home(
      1000015,
      'Builder\'s Hut',
      LevelItemType.buildings,
      maxLevel: 8,
    ),
    CocItemMapping.home(
      1000019,
      'Hidden Tesla',
      LevelItemType.defences,
      maxLevel: 17,
    ),
    CocItemMapping.home(
      1000020,
      'Spell Factory',
      LevelItemType.buildings,
      maxLevel: 9,
    ),
    CocItemMapping.home(1000021, 'X-Bow', LevelItemType.defences, maxLevel: 13),
    CocItemMapping.home(
      1000023,
      'Dark Elixir Drill',
      LevelItemType.buildings,
      maxLevel: 11,
    ),
    CocItemMapping.home(
      1000024,
      'Dark Elixir Storage',
      LevelItemType.buildings,
      maxLevel: 13,
    ),
    CocItemMapping.home(
      1000026,
      'Dark Barracks',
      LevelItemType.buildings,
      maxLevel: 13,
    ),
    CocItemMapping.home(
      1000027,
      'Inferno Tower',
      LevelItemType.defences,
      maxLevel: 12,
    ),
    CocItemMapping.home(
      1000028,
      'Air Sweeper',
      LevelItemType.defences,
      maxLevel: 7,
    ),
    CocItemMapping.home(
      1000029,
      'Dark Spell Factory',
      LevelItemType.buildings,
      maxLevel: 8,
    ),
    CocItemMapping.home(
      1000031,
      'Eagle Artillery',
      LevelItemType.defences,
      maxLevel: 7,
    ),
    CocItemMapping.home(
      1000032,
      'Bomb Tower',
      LevelItemType.defences,
      maxLevel: 13,
    ),
    CocItemMapping.home(
      1000059,
      'Workshop',
      LevelItemType.buildings,
      maxLevel: 9,
    ),
    CocItemMapping.home(1000064, 'B.O.B\'s Hut', LevelItemType.buildings),
    CocItemMapping.home(
      1000067,
      'Scattershot',
      LevelItemType.defences,
      maxLevel: 7,
    ),
    CocItemMapping.home(
      1000068,
      'Pet House',
      LevelItemType.buildings,
      maxLevel: 12,
    ),
    CocItemMapping.home(
      1000070,
      'Blacksmith',
      LevelItemType.buildings,
      maxLevel: 10,
    ),
    CocItemMapping.home(
      1000071,
      'Hero Hall',
      LevelItemType.buildings,
      maxLevel: 12,
    ),
    CocItemMapping.home(
      1000072,
      'Spell Tower',
      LevelItemType.defences,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      1000077,
      'Monolith',
      LevelItemType.defences,
      maxLevel: 5,
    ),
    CocItemMapping.home(
      1000079,
      'Multi-Gear Tower',
      LevelItemType.defences,
      maxLevel: 3,
    ),
    CocItemMapping.home(
      1000084,
      'Multi-Archer Tower',
      LevelItemType.defences,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      1000085,
      'Ricochet Cannon',
      LevelItemType.defences,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      1000086,
      'Revenge Tower',
      LevelItemType.defences,
      maxLevel: 2,
    ),
    CocItemMapping.home(
      1000089,
      'Firespitter',
      LevelItemType.defences,
      maxLevel: 3,
    ),
    CocItemMapping.home(1000093, 'Helper Hut', LevelItemType.buildings),
    CocItemMapping.home(1000097, 'Crafting Station', LevelItemType.buildings),
    CocItemMapping.home(
      1000102,
      'Super Wizard Tower',
      LevelItemType.defences,
      maxLevel: 2,
    ),
    CocItemMapping.home(12000000, 'Bomb', LevelItemType.traps, maxLevel: 14),
    CocItemMapping.home(
      12000001,
      'Spring Trap',
      LevelItemType.traps,
      maxLevel: 13,
    ),
    CocItemMapping.home(
      12000002,
      'Giant Bomb',
      LevelItemType.traps,
      maxLevel: 12,
    ),
    CocItemMapping.home(
      12000005,
      'Air Bomb',
      LevelItemType.traps,
      maxLevel: 13,
    ),
    CocItemMapping.home(
      12000006,
      'Seeking Air Mine',
      LevelItemType.traps,
      maxLevel: 8,
    ),
    CocItemMapping.home(
      12000008,
      'Skeleton Trap',
      LevelItemType.traps,
      maxLevel: 5,
    ),
    CocItemMapping.home(
      12000016,
      'Tornado Trap',
      LevelItemType.traps,
      maxLevel: 3,
    ),
    CocItemMapping.home(
      12000020,
      'Giga Bomb',
      LevelItemType.traps,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      28000000,
      'Barbarian King',
      LevelItemType.heroes,
      maxLevel: 110,
    ),
    CocItemMapping.home(
      28000001,
      'Archer Queen',
      LevelItemType.heroes,
      maxLevel: 110,
    ),
    CocItemMapping.home(
      28000002,
      'Grand Warden',
      LevelItemType.heroes,
      maxLevel: 85,
    ),
    CocItemMapping.home(
      28000004,
      'Royal Champion',
      LevelItemType.heroes,
      maxLevel: 55,
    ),
    CocItemMapping.home(
      28000006,
      'Minion Prince',
      LevelItemType.heroes,
      maxLevel: 95,
    ),
    CocItemMapping.home(
      28000007,
      'Dragon Duke',
      LevelItemType.heroes,
      maxLevel: 25,
    ),
    CocItemMapping.home(
      73000000,
      'L.A.S.S.I',
      LevelItemType.heroPets,
      maxLevel: 15,
    ),
    CocItemMapping.home(
      73000001,
      'Mighty Yak',
      LevelItemType.heroPets,
      maxLevel: 15,
    ),
    CocItemMapping.home(
      73000002,
      'Electro Owl',
      LevelItemType.heroPets,
      maxLevel: 15,
    ),
    CocItemMapping.home(
      73000003,
      'Unicorn',
      LevelItemType.heroPets,
      maxLevel: 15,
    ),
    CocItemMapping.home(
      73000004,
      'Phoenix',
      LevelItemType.heroPets,
      maxLevel: 10,
    ),
    CocItemMapping.home(
      73000007,
      'Poison Lizard',
      LevelItemType.heroPets,
      maxLevel: 15,
    ),
    CocItemMapping.home(
      73000008,
      'Diggy',
      LevelItemType.heroPets,
      maxLevel: 15,
    ),
    CocItemMapping.home(
      73000009,
      'Frosty',
      LevelItemType.heroPets,
      maxLevel: 15,
    ),
    CocItemMapping.home(
      73000010,
      'Spirit Fox',
      LevelItemType.heroPets,
      maxLevel: 10,
    ),
    CocItemMapping.home(
      73000011,
      'Angry Jelly',
      LevelItemType.heroPets,
      maxLevel: 10,
    ),
    CocItemMapping.home(
      73000016,
      'Sneezy',
      LevelItemType.heroPets,
      maxLevel: 10,
    ),
    CocItemMapping.home(
      73000017,
      'Greedy Raven',
      LevelItemType.heroPets,
      maxLevel: 10,
    ),
    CocItemMapping.home(
      4000000,
      'Barbarian',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 13,
    ),
    CocItemMapping.home(
      4000001,
      'Archer',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 14,
    ),
    CocItemMapping.home(
      4000002,
      'Goblin',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 10,
    ),
    CocItemMapping.home(
      4000003,
      'Giant',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 14,
    ),
    CocItemMapping.home(
      4000004,
      'Wall Breaker',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 14,
    ),
    CocItemMapping.home(
      4000005,
      'Balloon',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 13,
    ),
    CocItemMapping.home(
      4000006,
      'Wizard',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 14,
    ),
    CocItemMapping.home(
      4000007,
      'Healer',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 11,
    ),
    CocItemMapping.home(
      4000008,
      'Dragon',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 13,
    ),
    CocItemMapping.home(
      4000009,
      'P.E.K.K.A',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 13,
    ),
    CocItemMapping.home(
      4000010,
      'Minion',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 14,
    ),
    CocItemMapping.home(
      4000011,
      'Hog Rider',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 15,
    ),
    CocItemMapping.home(
      4000012,
      'Valkyrie',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 12,
    ),
    CocItemMapping.home(
      4000013,
      'Golem',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 15,
    ),
    CocItemMapping.home(
      4000015,
      'Witch',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 8,
    ),
    CocItemMapping.home(
      4000017,
      'Lava Hound',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 8,
    ),
    CocItemMapping.home(
      4000022,
      'Bowler',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 10,
    ),
    CocItemMapping.home(
      4000023,
      'Baby Dragon',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 12,
    ),
    CocItemMapping.home(
      4000024,
      'Miner',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 12,
    ),
    CocItemMapping.home(
      4000051,
      'Wall Wrecker',
      LevelItemType.siegeMachines,
      category: UpgradeCategory.homeLab,
      maxLevel: 6,
    ),
    CocItemMapping.home(
      4000052,
      'Battle Blimp',
      LevelItemType.siegeMachines,
      category: UpgradeCategory.homeLab,
      maxLevel: 6,
    ),
    CocItemMapping.home(
      4000053,
      'Yeti',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 8,
    ),
    CocItemMapping.home(
      4000058,
      'Ice Golem',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 9,
    ),
    CocItemMapping.home(
      4000059,
      'Electro Dragon',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 9,
    ),
    CocItemMapping.home(
      4000062,
      'Stone Slammer',
      LevelItemType.siegeMachines,
      category: UpgradeCategory.homeLab,
      maxLevel: 6,
    ),
    CocItemMapping.home(
      4000065,
      'Dragon Rider',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 6,
    ),
    CocItemMapping.home(
      4000075,
      'Siege Barracks',
      LevelItemType.siegeMachines,
      category: UpgradeCategory.homeLab,
      maxLevel: 6,
    ),
    CocItemMapping.home(
      4000082,
      'Headhunter',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      4000087,
      'Log Launcher',
      LevelItemType.siegeMachines,
      category: UpgradeCategory.homeLab,
      maxLevel: 6,
    ),
    CocItemMapping.home(
      4000091,
      'Flame Flinger',
      LevelItemType.siegeMachines,
      category: UpgradeCategory.homeLab,
      maxLevel: 5,
    ),
    CocItemMapping.home(
      4000092,
      'Battle Drill',
      LevelItemType.siegeMachines,
      category: UpgradeCategory.homeLab,
      maxLevel: 6,
    ),
    CocItemMapping.home(
      4000095,
      'Electro Titan',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 5,
    ),
    CocItemMapping.home(
      4000097,
      'Apprentice Warden',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      4000109,
      'Ruin Witch',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      4000110,
      'Root Rider',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      4000123,
      'Druid',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 6,
    ),
    CocItemMapping.home(
      4000132,
      'Thrower',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      4000135,
      'Troop Launcher',
      LevelItemType.siegeMachines,
      category: UpgradeCategory.homeLab,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      4000150,
      'Furnace',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      4000177,
      'Meteor Golem',
      LevelItemType.troops,
      category: UpgradeCategory.homeLab,
      maxLevel: 3,
    ),
    CocItemMapping.home(
      4000188,
      'Sky Wagon',
      LevelItemType.siegeMachines,
      category: UpgradeCategory.homeLab,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      26000000,
      'Lightning Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 13,
    ),
    CocItemMapping.home(
      26000001,
      'Healing Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 12,
    ),
    CocItemMapping.home(
      26000002,
      'Rage Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 7,
    ),
    CocItemMapping.home(
      26000003,
      'Jump Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 5,
    ),
    CocItemMapping.home(
      26000005,
      'Freeze Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 8,
    ),
    CocItemMapping.home(
      26000009,
      'Poison Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 12,
    ),
    CocItemMapping.home(
      26000010,
      'Earthquake Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 8,
    ),
    CocItemMapping.home(
      26000011,
      'Haste Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 7,
    ),
    CocItemMapping.home(
      26000016,
      'Clone Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 9,
    ),
    CocItemMapping.home(
      26000017,
      'Skeleton Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 8,
    ),
    CocItemMapping.home(
      26000028,
      'Bat Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 8,
    ),
    CocItemMapping.home(
      26000035,
      'Invisibility Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      26000053,
      'Recall Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 7,
    ),
    CocItemMapping.home(
      26000070,
      'Overgrowth Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 5,
    ),
    CocItemMapping.home(
      26000098,
      'Revive Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 5,
    ),
    CocItemMapping.home(
      26000109,
      'Ice Block Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 6,
    ),
    CocItemMapping.home(
      26000120,
      'Totem Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 4,
    ),
    CocItemMapping.home(
      26000123,
      'Angry Spell',
      LevelItemType.spells,
      category: UpgradeCategory.homeLab,
      maxLevel: 4,
    ),
    CocItemMapping.builder(
      1000033,
      'Walls',
      LevelItemType.defences,
      maxLevel: 10,
      isWall: true,
    ),
    CocItemMapping.builder(
      1000034,
      'Builder Hall',
      LevelItemType.buildings,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000035,
      'Elixir Collector',
      LevelItemType.buildings,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000036,
      'Elixir Storage',
      LevelItemType.buildings,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000037,
      'Gold Mine',
      LevelItemType.buildings,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000038,
      'Gold Storage',
      LevelItemType.buildings,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000039,
      'Clock Tower',
      LevelItemType.buildings,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000040,
      'Builder Barracks',
      LevelItemType.buildings,
      maxLevel: 12,
    ),
    CocItemMapping.builder(
      1000041,
      'Double Cannon',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(1000042, 'Army Camp', LevelItemType.buildings),
    CocItemMapping.builder(
      1000043,
      'Hidden Tesla',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000044,
      'Cannon',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000045,
      'Multi Mortar',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000046,
      'Star Laboratory',
      LevelItemType.buildings,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000047,
      'B.O.T.O\'s Shack',
      LevelItemType.buildings,
    ),
    CocItemMapping.builder(
      1000048,
      'Archer Tower',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000049,
      'Reinforcement Camp',
      LevelItemType.buildings,
    ),
    CocItemMapping.builder(
      1000050,
      'Firecrackers',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000051,
      'Guard Post',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000052,
      'Mega Tesla',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000053,
      'Battle Machine Altar',
      LevelItemType.buildings,
    ),
    CocItemMapping.builder(
      1000054,
      'Air Bombs',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000055,
      'Crusher',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000056,
      'Roaster',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000057,
      'Giant Cannon',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000058,
      'Gem Mine',
      LevelItemType.buildings,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      1000063,
      'Lava Launcher',
      LevelItemType.defences,
      maxLevel: 10,
    ),
    CocItemMapping.builder(1000065, 'B.O.B Control', LevelItemType.buildings),
    CocItemMapping.builder(
      1000078,
      'O.T.T.O\'s Outpost',
      LevelItemType.buildings,
    ),
    CocItemMapping.builder(
      1000080,
      'Battle Copter Altar',
      LevelItemType.buildings,
    ),
    CocItemMapping.builder(
      1000081,
      'X-Bow',
      LevelItemType.defences,
      maxLevel: 5,
    ),
    CocItemMapping.builder(
      1000082,
      'Healing Hut',
      LevelItemType.buildings,
      maxLevel: 6,
    ),
    CocItemMapping.builder(
      12000010,
      'Spring Trap',
      LevelItemType.traps,
      maxLevel: 5,
    ),
    CocItemMapping.builder(
      12000011,
      'Push Trap',
      LevelItemType.traps,
      maxLevel: 10,
    ),
    CocItemMapping.builder(12000013, 'Mine', LevelItemType.traps, maxLevel: 10),
    CocItemMapping.builder(
      12000014,
      'Mega Mine',
      LevelItemType.traps,
      maxLevel: 10,
    ),
    CocItemMapping.builder(
      28000003,
      'Battle Machine',
      LevelItemType.heroes,
      maxLevel: 35,
    ),
    CocItemMapping.builder(
      28000005,
      'Battle Copter',
      LevelItemType.heroes,
      maxLevel: 35,
    ),
    CocItemMapping.builder(
      4000031,
      'Raged Barbarian',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
    CocItemMapping.builder(
      4000032,
      'Sneaky Archer',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
    CocItemMapping.builder(
      4000033,
      'Beta Minion',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
    CocItemMapping.builder(
      4000034,
      'Boxer Giant',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
    CocItemMapping.builder(
      4000035,
      'Bomber',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
    CocItemMapping.builder(
      4000036,
      'Power P.E.K.K.A',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
    CocItemMapping.builder(
      4000037,
      'Cannon Cart',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
    CocItemMapping.builder(
      4000038,
      'Drop Ship',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
    CocItemMapping.builder(
      4000041,
      'Baby Dragon',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
    CocItemMapping.builder(
      4000042,
      'Night Witch',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
    CocItemMapping.builder(
      4000070,
      'Hog Glider',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
    CocItemMapping.builder(
      4000106,
      'Electrofire Wizard',
      LevelItemType.troops,
      category: UpgradeCategory.builderBaseStarLab,
      maxLevel: 20,
    ),
  ];

  /// Looks up an item mapping by its numeric [dataId]. Ids are unique across
  /// Home Village and Builder Base, so [section] is not needed.
  static CocItemMapping? lookup(int dataId, {String? section}) {
    final direct = _mappings[dataId];
    if (direct != null) return direct;

    // Tolerate 7-digit variants (e.g. 2600000 for 26000000).
    for (final base in const [26000000, 28000000, 73000000]) {
      final short = base ~/ 10;
      if (dataId >= short && dataId < short + 100000) {
        return _mappings[base + (dataId - short)];
      }
    }
    return null;
  }

  /// Extends the catalogue dynamically with custom or newly discovered items.
  static void registerMapping(CocItemMapping mapping) {
    _mappings[mapping.dataId] = mapping;
  }

  /// Returns all currently registered mappings.
  static List<CocItemMapping> get allMappings => _mappings.values.toList();
}
