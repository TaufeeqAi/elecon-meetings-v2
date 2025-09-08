// lib/core/config/flavor_config.dart
enum FlavorType { development, staging, production }

class FlavorConfig {
  final FlavorType flavor;
  final String name;
  final String appTitle;
  final String bundleId;
  final bool showBanner;
  final Map<String, dynamic> variables;

  static FlavorConfig? _instance;

  FlavorConfig._({
    required this.flavor,
    required this.name,
    required this.appTitle,
    required this.bundleId,
    required this.showBanner,
    required this.variables,
  });

  static FlavorConfig get instance => _instance!;

  static void initialize({
    required FlavorType flavor,
    required String name,
    required String appTitle,
    required String bundleId,
    bool showBanner = false,
    Map<String, dynamic> variables = const {},
  }) {
    _instance = FlavorConfig._(
      flavor: flavor,
      name: name,
      appTitle: appTitle,
      bundleId: bundleId,
      showBanner: showBanner,
      variables: variables,
    );
  }

  static bool get isDevelopment => _instance?.flavor == FlavorType.development;
  static bool get isStaging => _instance?.flavor == FlavorType.staging;
  static bool get isProduction => _instance?.flavor == FlavorType.production;

  T getVariable<T>(String key, {required T defaultValue}) {
    return variables[key] as T? ?? defaultValue;
  }
}
