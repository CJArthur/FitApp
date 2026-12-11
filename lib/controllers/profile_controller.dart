import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:fitapp/data/dao/profile_dao.dart';
import 'package:fitapp/data/models/user_profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends ChangeNotifier {
  ProfileController(this._dao);

  final ProfileDao _dao;
  final _picker = ImagePicker();
  UserProfile _profile = const UserProfile();
  UserProfile get profile => _profile;

  Uint8List? _photo;
  Uint8List? get photo => _photo;
  bool _isPickingPhoto = false;
  bool get isPickingPhoto => _isPickingPhoto;
  String? _photoError;
  String? get photoError => _photoError;
  bool get canTakePhoto => Platform.isAndroid || Platform.isIOS;

  bool _isLoading = true;
  bool get isLoading => _isLoading;
  String? _loadError;
  String? get loadError => _loadError;

  // Настройки интерфейса пока действуют в пределах запуска приложения.
  bool _isDarkMode = true;
  bool get isDarkMode => _isDarkMode;

  void setDarkMode(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }

  Future<void> load() async {
    _isLoading = true;
    _loadError = null;
    notifyListeners();
    try {
      _profile = await _dao.getProfile();
      _photo = await _dao.getPhoto();
      if (Platform.isAndroid) await _restorePhoto();
    } catch (_) {
      _loadError = 'Не удалось загрузить профиль';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> pickPhoto(ImageSource source) async {
    if (_isLoading || _isPickingPhoto) return;

    _isPickingPhoto = true;
    _photoError = null;
    notifyListeners();
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 768,
        maxHeight: 768,
        imageQuality: 85,
        requestFullMetadata: false,
      );
      if (file != null) await _savePhoto(file);
    } catch (_) {
      _photoError = source == ImageSource.camera
          ? 'Не удалось сохранить снимок. Попробуйте ещё раз.'
          : 'Не удалось сохранить фото. Попробуйте выбрать другой файл.';
    } finally {
      _isPickingPhoto = false;
      notifyListeners();
    }
  }

  Future<void> _restorePhoto() async {
    // Android может перезапустить приложение, пока открыта камера или галерея.
    try {
      final result = await _picker.retrieveLostData();
      if (result.exception != null) throw result.exception!;
      final files = result.files;
      if (files != null && files.isNotEmpty) await _savePhoto(files.first);
    } catch (_) {
      _photoError = 'Не удалось восстановить фото. Выберите его ещё раз.';
    }
  }

  Future<void> _savePhoto(XFile file) async {
    // На Windows выбор файла не уменьшает фото, поэтому проверяем размер.
    const maxPhotoBytes = 20 * 1024 * 1024;
    if (await file.length() > maxPhotoBytes) {
      _photoError = 'Размер фото должен быть до 20 МБ.';
      return;
    }

    final buffer = await ui.ImmutableBuffer.fromUint8List(
      await file.readAsBytes(),
    );
    // Уменьшаем длинную сторону до 384 пикселей, сохраняя пропорции.
    final codec = await ui.instantiateImageCodecWithSize(
      buffer,
      getTargetSize: (width, height) {
        const maxSide = 384;
        if (width <= maxSide && height <= maxSide) {
          return const ui.TargetImageSize();
        }
        return width >= height
            ? const ui.TargetImageSize(width: maxSide)
            : const ui.TargetImageSize(height: maxSide);
      },
    );
    final ui.Image image;
    try {
      image = (await codec.getNextFrame()).image;
    } finally {
      codec.dispose();
    }

    try {
      // Храним небольшой PNG в SQLite, чтобы фото пережило очистку кэша.
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      if (png == null) throw StateError('Не удалось создать PNG');
      final bytes = Uint8List.sublistView(png);
      await _dao.savePhoto(bytes);
      _photo = bytes;
    } finally {
      image.dispose();
    }
  }

  Future<void> save(UserProfile profile) async {
    await _dao.save(profile);
    // Обновляем сохранённое состояние только после успешной записи в БД.
    // Пока пользователь печатает в форме, верхние карточки не меняются.
    _profile = profile;
    notifyListeners();
  }
}
