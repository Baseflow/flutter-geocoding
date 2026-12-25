## 1.1.2

- Adds the `FlutterFramework` dependency to `Package.swift`, as Flutter's Swift
  Package Manager guide for plugin authors now asks. Fixes #332.

## 1.1.1

- Fixes an iOS/macOS crash (`SIGABRT`) when a pending `CLGeocoder` request
  completes after the Flutter engine detaches. Fixes #327.

## 1.1.0

- Raises the minimum SDK to Dart 3.12 and Flutter 3.44.
- Migrates the example app to `baseflow_plugin_template` 3.0.0 and from `package:flutter/material.dart`, which Flutter 3.47 deprecated, to `package:material_ui`.

## 1.0.3

- Moves `pigeon` from `dependencies` to `dev_dependencies`. Pigeon is a
  build-time code generator; the generated `geocoding.g.dart` does not import it
  at runtime. Declaring it as a runtime dependency leaked pigeon's `analyzer`
  version constraint into consuming apps. This matches `geocoding_android`,
  which already declares pigeon under `dev_dependencies`. Fixes #304.

## 1.0.2

- Registers the `GeocodingDarwinFactory` class as `dartPluginClass` factory to
  ensure the plugin automatically registers it self correctly.

## 1.0.1

- Updates the example app to demonstrate Darwin-specific native CLGeocoder
  methods via `clgeocoder.dart`.

## 1.0.0

- Initial release of the geocoding_darwin package containing easy geocoding and
  reverse-geocoding features for iOS and macOS.
