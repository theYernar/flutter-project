---
name: rename-app
description: Rename a Flutter project's Dart package name, app titles, and native Android/iOS identifiers (applicationId, namespace, bundle identifier, display name). Use when the user asks to rename the app, replace default template names (e.g. flutter_project, Project, com.example.project), or rebrand native app metadata for Android and iOS.
---

# Rename App

Rename all Dart, Flutter, Android, and iOS app names, package names, and native identifiers consistently without leaving stale references or broken imports.

## Inputs

Determine from the user's request (ask if ambiguous):

- **Display name** (Title Case, e.g. `Sartoria`) — used for user-visible app titles (`android:label`, `CFBundleDisplayName`, `MaterialApp.title`).
- **Package / technical name** (`snake_case`, e.g. `sartoria`) — used for `pubspec.yaml` `name`, Dart `package:` imports, `CFBundleName`, and default bundle/application ID suffix.
- **Bundle / Application ID** (optional, e.g. `com.company.sartoria`) — if not explicitly specified by the user, keep the existing reverse-domain prefix (e.g. `com.example.<package_name>`).

## Workflow

### 1. Discover Current Names

Before editing, inspect current identifiers across the repository:

- `pubspec.yaml` (`name:`)
- `lib/` and `test/` (`package:<old_name>/` imports and `MaterialApp` `title` / `onGenerateTitle`)
- `android/app/src/main/AndroidManifest.xml` (`android:label`)
- `android/app/build.gradle.kts` or `android/app/build.gradle` (`namespace`, `applicationId`)
- `android/app/src/main/kotlin/.../MainActivity.kt` (or `java/.../MainActivity.java`)
- `ios/Runner/Info.plist` (`CFBundleDisplayName`, `CFBundleName`)
- `ios/Runner.xcodeproj/project.pbxproj` (`PRODUCT_BUNDLE_IDENTIFIER`)

### 2. Update Dart & Flutter

1. Update `name:` in `pubspec.yaml` to `<package_name>`.
2. Replace all `package:<old_name>/` imports with `package:<package_name>/` across `lib/` and `test/`.
3. Update `title` and `onGenerateTitle` in `MaterialApp` / `MaterialApp.router` (e.g. `lib/src/feature/app/presentation/material_context.dart`) to `<Display Name>`.

### 3. Update Android

1. Update `android:label` in `android/app/src/main/AndroidManifest.xml` to `<Display Name>`.
2. Update `namespace` and `applicationId` in `android/app/build.gradle.kts` (or `build.gradle`) to `<bundle_id>`.
3. Move `MainActivity.kt` (or `MainActivity.java`) to the directory matching the new `<bundle_id>` path, remove the old empty directory, and update the `package` declaration at the top of `MainActivity`.

### 4. Update iOS

1. Update `ios/Runner/Info.plist`:
   - `CFBundleDisplayName` → `<Display Name>`
   - `CFBundleName` → `<package_name>`
2. Update `PRODUCT_BUNDLE_IDENTIFIER` in `ios/Runner.xcodeproj/project.pbxproj`:
   - App target → `<bundle_id>`
   - Test target (`RunnerTests`) → `<bundle_id>.RunnerTests`

### 5. Verify

1. Search the repository (e.g. `git grep "<old_name>"`) to confirm no stale package imports or native identifiers remain.
2. Run `flutter pub get` (or `flutter pub get --offline` if offline) to regenerate `.dart_tool/package_config.json`.
3. Run `make check` (or `dart format .` and `flutter analyze`) and verify there are no compilation errors or broken imports.
4. Report all updated files and identifiers concisely to the user.
