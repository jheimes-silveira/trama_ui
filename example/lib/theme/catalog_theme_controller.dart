import 'package:material_ui/material_ui.dart';

import 'catalog_theme_preset.dart';
import 'catalog_theme_storage.dart';

/// Controlador de estado responsável pelo tema ativo e pelo [ThemeMode] do
/// catálogo de documentação, com persistência via [CatalogThemeStorage].
class CatalogThemeController extends ChangeNotifier {
  /// Cria um [CatalogThemeController].
  ///
  /// Inicia em [CatalogThemeId.tramaDefault] e [ThemeMode.light].
  CatalogThemeController({CatalogThemeStorage? storage})
    : _storage = storage ?? const SharedPreferencesCatalogThemeStorage();

  final CatalogThemeStorage _storage;

  CatalogThemeId _themeId = CatalogThemeId.tramaDefault;
  ThemeMode _themeMode = ThemeMode.light;
  bool _disposed = false;

  /// Identificador do preset de tema atualmente ativo.
  CatalogThemeId get themeId => _themeId;

  /// Modo de tema (claro/escuro) atualmente ativo.
  ThemeMode get themeMode => _themeMode;

  /// Preset completo correspondente ao [themeId] ativo.
  CatalogThemePreset get activePreset => catalogThemePresetById(_themeId);

  /// Carrega as preferências persistidas do storage, aplicando fallback seguro
  /// para [CatalogThemeId.tramaDefault] e [ThemeMode.light] quando ausentes.
  Future<void> load() async {
    final savedThemeId = await _storage.loadThemeId();
    final savedThemeMode = await _storage.loadThemeMode();
    if (_disposed) {
      return;
    }

    final nextThemeId = savedThemeId ?? CatalogThemeId.tramaDefault;
    final nextThemeMode = savedThemeMode ?? ThemeMode.light;

    if (nextThemeId == _themeId && nextThemeMode == _themeMode) {
      return;
    }

    _themeId = nextThemeId;
    _themeMode = nextThemeMode;
    notifyListeners();
  }

  /// Seleciona um novo preset de tema.
  ///
  /// Operação idempotente: quando [id] já é o tema ativo, não notifica
  /// listeners nem grava novamente no storage.
  Future<void> selectTheme(CatalogThemeId id) async {
    if (id == _themeId) {
      return;
    }
    _themeId = id;
    notifyListeners();
    await _storage.saveThemeId(id);
  }

  /// Define explicitamente o [ThemeMode] ativo.
  ///
  /// Operação idempotente: quando [mode] já é o modo ativo, não notifica
  /// listeners nem grava novamente no storage.
  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) {
      return;
    }
    _themeMode = mode;
    notifyListeners();
    await _storage.saveThemeMode(mode);
  }

  /// Alterna entre [ThemeMode.light] e [ThemeMode.dark], notificando
  /// imediatamente e persistindo a escolha no storage.
  Future<void> toggleThemeMode() async {
    final nextMode = _themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    await setThemeMode(nextMode);
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
