import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Wrapper autour de SharedPreferences pour centraliser les préférences.
class PreferencesApp {
  final SharedPreferences _prefs;

  PreferencesApp(this._prefs);

  static const String _cleOnboardingVu = 'onboarding_vu';
  static const String _cleSeedDesactive = 'seed_desactive';

  // ───────────────────────────────────────────────
  // ONBOARDING
  // ───────────────────────────────────────────────

  bool get onboardingVu => _prefs.getBool(_cleOnboardingVu) ?? false;

  Future<void> marquerOnboardingVu() async {
    await _prefs.setBool(_cleOnboardingVu, true);
  }

  Future<void> resetOnboarding() async {
    await _prefs.remove(_cleOnboardingVu);
  }

  // ───────────────────────────────────────────────
  // SEED DE DÉMO (données fictives au 1er lancement)
  // ───────────────────────────────────────────────

  /// true = les données de démo (SIPEN, Aïssatou, etc.) sont désactivées.
  bool get seedDesactive => _prefs.getBool(_cleSeedDesactive) ?? false;

  Future<void> setSeedDesactive(bool value) async {
    await _prefs.setBool(_cleSeedDesactive, value);
  }
}

/// Provider global — overridé dans main.dart.
final preferencesAppProvider = Provider<PreferencesApp>((ref) {
  throw UnimplementedError(
      'preferencesAppProvider doit être overridé dans main()');
});