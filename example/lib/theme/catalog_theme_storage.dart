import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'catalog_theme_preset.dart';

/// Contrato de persistência das preferências de tema do catálogo.
abstract interface class CatalogThemeStorage {
  /// Carrega o [CatalogThemeId] salvo, ou `null` quando ausente ou inválido.
  Future<CatalogThemeId?> loadThemeId();

  /// Carrega o [ThemeMode] salvo, ou `null` quando ausente ou inválido.
  Future<ThemeMode?> loadThemeMode();

  /// Persiste o [CatalogThemeId] selecionado.
  Future<void> saveThemeId(CatalogThemeId id);

  /// Persiste o [ThemeMode] selecionado.
  Future<void> saveThemeMode(ThemeMode mode);
}

/// Implementação de [CatalogThemeStorage] usando `shared_preferences`.
class SharedPreferencesCatalogThemeStorage implements CatalogThemeStorage {
  /// Cria um [SharedPreferencesCatalogThemeStorage].
  const SharedPreferencesCatalogThemeStorage();

  /// Chave usada para persistir o identificador do preset de tema.
  static const String themeIdKey = 'trama_catalog_theme_id';

  /// Chave usada para persistir o modo de brilho (`ThemeMode`).
  static const String themeModeKey = 'trama_catalog_theme_mode';

  @override
  Future<CatalogThemeId?> loadThemeId() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.get(themeIdKey);
    if (raw is! String) {
      return null;
    }
    for (final value in CatalogThemeId.values) {
      if (value.name == raw) {
        return value;
      }
    }
    return null;
  }

  @override
  Future<ThemeMode?> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.get(themeModeKey);
    if (raw is! String) {
      return null;
    }
    for (final value in ThemeMode.values) {
      if (value.name == raw) {
        return value;
      }
    }
    return null;
  }

  @override
  Future<void> saveThemeId(CatalogThemeId id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(themeIdKey, id.name);
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(themeModeKey, mode.name);
  }
}

/// Implementação em memória de [CatalogThemeStorage] para testes determinísticos.
class InMemoryCatalogThemeStorage implements CatalogThemeStorage {
  /// Cria um [InMemoryCatalogThemeStorage] com valores iniciais opcionais.
  InMemoryCatalogThemeStorage({
    CatalogThemeId? initialThemeId,
    ThemeMode? initialThemeMode,
  }) : _themeId = initialThemeId,
       _themeMode = initialThemeMode;

  CatalogThemeId? _themeId;
  ThemeMode? _themeMode;

  @override
  Future<CatalogThemeId?> loadThemeId() async => _themeId;

  @override
  Future<ThemeMode?> loadThemeMode() async => _themeMode;

  @override
  Future<void> saveThemeId(CatalogThemeId id) async {
    _themeId = id;
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    _themeMode = mode;
  }
}
