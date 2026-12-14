import 'package:flutter/cupertino.dart';

// Настройки интерфейса отделены от личных данных пользователя.
// Пока они хранятся в памяти и действуют до закрытия приложения.
class AppSettingsController extends ChangeNotifier {
  bool _isDarkMode = true;
  bool get isDarkMode => _isDarkMode;

  void setDarkMode(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }
}
