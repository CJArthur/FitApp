import 'package:fitapp/controllers/profile_controller.dart';
import 'package:fitapp/widgets/settings/account_section.dart';
import 'package:fitapp/widgets/settings/app_settings_section.dart';
import 'package:fitapp/widgets/settings/profile_form.dart';
import 'package:fitapp/widgets/settings/profile_header.dart';
import 'package:fitapp/theme/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

// Экран отвечает за загрузку профиля и расположение готовых блоков.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProfileController>();
    if (controller.isLoading) {
      return const Center(child: CupertinoActivityIndicator());
    }
    if (controller.loadError != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(controller.loadError!),
            CupertinoButton(
              onPressed: controller.load,
              child: const Text('Повторить'),
            ),
          ],
        ),
      );
    }

    return CupertinoPageScaffold(
      // Все четыре блока остаются в дереве при прокрутке.
      // Поэтому введённый текст формы не теряется при переходе вниз страницы.
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Шапка обновится после сохранения и notifyListeners в контроллере.
            ProfileHeader(
              profile: controller.profile,
              avatar: _ProfilePhoto(controller: controller),
            ),
            // Форма создаётся после загрузки: поля сразу содержат данные из БД.
            ProfileForm(initialProfile: controller.profile),
            const AppSettingsSection(),
            const AccountSection(),
          ],
        ),
      ),
    );
  }
}

class _ProfilePhoto extends StatelessWidget {
  const _ProfilePhoto({required this.controller});

  final ProfileController controller;

  Future<void> _choosePhoto(BuildContext context) async {
    final source = await showCupertinoModalPopup<ImageSource>(
      context: context,
      builder: (sheetContext) => CupertinoActionSheet(
        title: const Text('Фото профиля'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(sheetContext, ImageSource.gallery),
            child: Text(
              controller.canTakePhoto ? 'Выбрать из галереи' : 'Выбрать файл',
            ),
          ),
          if (controller.canTakePhoto)
            CupertinoActionSheetAction(
              onPressed: () => Navigator.pop(sheetContext, ImageSource.camera),
              child: const Text('Сфотографироваться'),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(sheetContext),
          child: const Text('Отмена'),
        ),
      ),
    );

    if (source != null && context.mounted) await controller.pickPhoto(source);
  }

  @override
  Widget build(BuildContext context) {
    final photo = controller.photo;
    final error = controller.photoError;
    return Column(
      children: [
        CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: controller.isPickingPhoto
              ? null
              : () => _choosePhoto(context),
          child: Column(
            children: [
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.accentCard.resolveFrom(context),
                  border: Border.all(
                    color: AppColors.accent.resolveFrom(context),
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: photo == null
                      ? const Icon(
                          CupertinoIcons.person_fill,
                          size: 42,
                          color: CupertinoColors.systemGrey,
                        )
                      : Image.memory(photo, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 8),
              if (controller.isPickingPhoto)
                const CupertinoActivityIndicator()
              else
                Text(photo == null ? 'Добавить фото' : 'Изменить фото'),
            ],
          ),
        ),
        if (error != null)
          Text(
            error,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: CupertinoColors.systemRed.resolveFrom(context),
            ),
          ),
      ],
    );
  }
}
