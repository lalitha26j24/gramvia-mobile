import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccessibilityController extends ChangeNotifier {
  AccessibilityController._();

  static final AccessibilityController instance = AccessibilityController._();

  static const _textScaleKey = 'gramvia_a11y_text_scale_v1';
  static const _highContrastKey = 'gramvia_a11y_high_contrast_v1';
  static const _lowEndModeKey = 'gramvia_perf_low_end_v1';
  static const _dataSaverKey = 'gramvia_perf_data_saver_v1';
  static const _screenReaderKey = 'gramvia_a11y_screen_reader_v1';

  double _textScale = 1.0;
  bool _highContrast = false;
  bool _lowEndMode = false;
  bool _dataSaver = false;
  bool _enhancedScreenReader = true;

  double get textScale => _textScale;
  bool get highContrast => _highContrast;
  bool get lowEndMode => _lowEndMode;
  bool get dataSaver => _dataSaver;
  bool get enhancedScreenReader => _enhancedScreenReader;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _textScale = (prefs.getDouble(_textScaleKey) ?? 1.0).clamp(0.9, 1.5);
    _highContrast = prefs.getBool(_highContrastKey) ?? false;
    _lowEndMode = prefs.getBool(_lowEndModeKey) ?? false;
    _dataSaver = prefs.getBool(_dataSaverKey) ?? false;
    _enhancedScreenReader = prefs.getBool(_screenReaderKey) ?? true;
    notifyListeners();
  }

  Future<void> setTextScale(double value) async {
    _textScale = value.clamp(0.9, 1.5);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_textScaleKey, _textScale);
  }

  Future<void> setHighContrast(bool value) async {
    _highContrast = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_highContrastKey, value);
  }

  Future<void> setLowEndMode(bool value) async {
    _lowEndMode = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_lowEndModeKey, value);
  }

  Future<void> setDataSaver(bool value) async {
    _dataSaver = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_dataSaverKey, value);
  }

  Future<void> setEnhancedScreenReader(bool value) async {
    _enhancedScreenReader = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_screenReaderKey, value);
  }
}
