# Clash Command

<p align="center">
  <img src="assets/branding/logo.png" alt="Clash Command Logo" width="140" style="border-radius: 24px;" />
  <br>
  <strong>Offline-first Clash of Clans upgrade & builder tracker for Android</strong>
</p>

<!--
SEO description: Clash Command is an offline-first Flutter Android app for tracking Clash of Clans upgrade timers, managing multiple villages, monitoring builder availability, and scheduling local reminders.
Keywords: Clash Command, Clash of Clans timer tracker, Flutter Android app, offline upgrade assistant, village timer manager, local SQLite app, APK build guide, Drift SQLite, Riverpod
-->

Clash Command is an Android-first, offline-first Flutter application designed to track Clash of Clans upgrades, monitor builder availability, and schedule local completion reminders. It is intentionally local-first, privacy-friendly, and lightweight—operating with zero cloud dependencies, user accounts, or external backends.

---

## Features

- **Clash of Clans JSON Import**: 100% offline import of official Clash of Clans export JSON via document picker or paste. Recognizes buildings, traps, units, siege machines, heroes, spells, pets, equipment, and Builder Base data. Maps 190+ verified game IDs, preserves quantities across levels (e.g. walls), schedules future timers as active upgrades, flags expired timers, and provides Merge vs Replace modes with duplicate snapshot detection.
- **Complete Application Backup & Restore**: Portable `.clashcommandbackup` archive containing versioned manifest, SQLite database, and user preferences. Pre-restore validation, automatic safety backup creation before destructive restore, atomic transactions, and automatic notification reconciliation.
- **Pending for Town Hall & Builder Hall**: Checklist screen (Levels → checklist icon) with Home and Builder Base tabs showing, for the village's Town Hall / Builder Hall, which buildings are not built yet and which are below max level, grouped by type with upgrade steps left. Built on built-in TH1–TH18 and BH1–BH10 tables of item counts and max levels (Home Village includes troops, spells, siege machines and hero pets; Builder Base includes Star Lab troops).
- **Multi-Village Management**: Profile-first opening screen with quick village switching, inline profile editing, and bottom-right floating action button. Configure Town Hall levels, Builder Hall levels, notes, and builder capacities (1–6 builders).
- **Light & Dark Theme Modes**: Material 3 dark (default) and light themes with system default option, immediate reactive switching, and dynamic color palettes.
- **Relative Completion Dates**: Live countdowns and friendly completion targets (`Today, 8:45 PM`, `Tomorrow, 10:30 AM`, or localized calendar dates for later days).
- **Navigation Hierarchy**: Distinct Back navigation and dedicated Home action returning to the active village Dashboard, backed by Android system back `PopScope` integration.
- **Strict Profile Scoping**: All internal tabs (Dashboard, Planner, Levels, Settings) are strictly scoped to the active profile chosen at startup.
- **Five Upgrade Categories & Facilities**: Dedicated tracking for **Home Village — Builder**, **Home Village — Laboratory**, **Home Village — Pet House**, **Builder Base — Builder**, and **Builder Base — Star Laboratory**.
- **Upgrade Name Autocomplete & Local Catalogue**: Built-in, verified catalogue of buildings, troops, heroes, spells, and defenses with instant case-insensitive search and level suggestions. Fully customizable with local user suggestion persistence.
- **Optional From Level & To Level Tracking**: Track upgrade progressions clearly (e.g. `Archer Tower · Lv. 18 → 19`) with intelligent auto-suggestion and level validation.
- **Upgrade Tracking & Timing**: Accurate countdown timers computed from absolute UTC timestamps with live second-by-second countdown when under 5 minutes remain. Supports custom remaining durations and builder slot assignment.
- **Inspect & Edit Upgrades**: Tap any active upgrade to view progress, start time, expected completion, levels, notes, and quick actions (Complete, Edit, Cancel, Delete).
- **Activity History & Audit Trail**: Full event logging of village modifications and upgrade status transitions stored in local SQLite, filterable by village and event type.
- **Native Android Home-Screen Widgets**: Glanceable **Upgrade Overview** and **Builder Status** widgets for your Android home screen displaying active countdowns, progress, and free builder availability.
- **Local Completion Reminders**: Configurable local notifications for upgrade completion and upcoming warnings (60m, 30m, 10m, 5m, 1m) with in-app permission checks and diagnostic metrics.
- **Modern Dark UI**: Material 3 dark-themed interface built for tactical focus.
- **Offline & Private**: All data is stored locally in an embedded SQLite database using Drift. No tracking, no analytics, no external network calls.

---

## Tech Stack

- **Framework**: [Flutter](https://flutter.dev) (Dart 3.x)
- **State Management**: [Riverpod](https://riverpod.dev)
- **Local Persistence**: [Drift](https://drift.simonbinder.eu/) (SQLite) with automated schema migrations
- **Local Notifications**: `flutter_local_notifications` (Android notification channels & timezone scheduling)
- **Home Screen Widgets**: Native Android AppWidgets powered by `home_widget`
- **Design System**: Material 3 Dark Theme with custom branding and adaptive launcher icons

---

## Repository Structure

```
├── android/                 # Android native project, adaptive icons, Gradle configuration
├── assets/                  # Branding assets (emblem, transparent badges)
├── docs/                    # Architecture guides, release workflow, and technical docs
│   ├── releases.md          # Versioning strategy, APK build, and release checklist
│   ├── architecture.md      # Full architecture specification
│   └── prod.md              # Production specifications & data model
├── lib/                     # Flutter application source code
│   ├── core/                # Colors, themes, and shared utilities
│   ├── database/            # Drift SQLite database, tables, and DAOs
│   ├── features/            # Feature modules (dashboard, villages, upgrades, history, settings)
│   └── main.dart            # Application entry point
├── scripts/                 # Asset generation scripts (Pillow-based branding)
├── test/                    # Unit, DAO, service, and widget test suite
├── CHANGELOG.md             # Version history adhering to Keep a Changelog
├── Makefile                 # Convenient build and run targets
└── pubspec.yaml             # Dependencies and app metadata (v0.14.4+12)
```

---

## Prerequisites

- **Flutter SDK**: 3.24+ (Dart 3.5+)
- **Android SDK**: API 34+ (with Build-Tools 34.0.0+)
- **Java**: JDK 17
- Android device or emulator running Android 8.0+ (API 26+)

Set up your Android environment (Linux/macOS):

```bash
export ANDROID_HOME="$HOME/android-sdk"
export ANDROID_SDK_ROOT="$HOME/android-sdk"
export PATH="$HOME/flutter/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"
flutter doctor
```

---

## Quick Start

### 1. Clone & Install Dependencies

```bash
git clone https://github.com/AmruthLP12/clash-command.git
cd clash-command
flutter pub get
```

### 2. Run on a Connected Android Device or Emulator

```bash
flutter devices
flutter run
```

### 3. Run on Web / Chrome (Optional)

```bash
# In Google Chrome
make run-chrome-port PORT=8081

# Or as a local network web server
make run-web-ip PORT=8080
```

---

## Building Android APKs

### Debug APK (For Testing)

```bash
make build-apk-debug
# Output: build/app/outputs/flutter-apk/app-debug.apk
```

### Release APK (Optimized & Tree-Shaken)

```bash
make build-apk-release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Release Signing Setup

By default, release builds compile with debug keys so testers can immediately install them. To sign with a production key:

1. Generate your release keystore:
   ```bash
   keytool -genkey -v -keystore android/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias clashcommand
   ```
2. Create `android/key.properties` (ignored by git):
   ```properties
   storePassword=YOUR_STORE_PASSWORD
   keyPassword=YOUR_KEY_PASSWORD
   keyAlias=clashcommand
   storeFile=../upload-keystore.jks
   ```
3. Run `make build-apk-release`.

See [docs/releases.md](docs/releases.md) for full release, versioning, and distribution details.

---

## Branding & Asset Generation

Master brand emblems and multi-density Android launcher icons (legacy and adaptive mipmaps) can be regenerated reproducibly:

```bash
make branding
# Or: python3 scripts/generate_branding_assets.py
```

---

## Testing & Quality Assurance

Run the test suite and static analysis:

```bash
# Run static analysis
make analyze
# flutter analyze

# Run all unit, service, and widget tests
make test
# flutter test
```

---

## Useful Makefile Commands

| Command | Description |
| :--- | :--- |
| `make help` | Display available commands |
| `make test` | Run all automated tests |
| `make analyze` | Run static Dart analysis |
| `make build-apk-debug` | Build unoptimized debug APK |
| `make build-apk-release` | Build AOT-compiled release APK |
| `make build-appbundle` | Build Android App Bundle (`.aab`) |
| `make branding` | Regenerate logo and adaptive Android icons |
| `make clean` | Clean Flutter build cache and generated files |

---

## Documentation Links

- [Release & Versioning Guide](docs/releases.md)
- [Changelog](CHANGELOG.md)
- [Architecture Details](docs/architecture.md)
- [Product Specifications](docs/prod.md)
- [Development Guide](docs/development-guide.md)
- [Support Clash Command](SUPPORT.md)

---

## Support & Contributions

Clash Command is 100% free, offline-first, and ad-free. If you find the app helpful and want to support ongoing development, see [SUPPORT.md](SUPPORT.md) for voluntary contribution options including UPI (`9739337301@jupiteraxis`), Ko-fi, and PayPal.

---

## License

Personal and community project. Not affiliated with, endorsed, sponsored, or specifically approved by Supercell.
