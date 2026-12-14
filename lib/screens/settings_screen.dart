import 'package:fitapp/l10n/app_localizations.dart';
import 'package:fitapp/controllers/profile_controller.dart';
import 'package:fitapp/widgets/settings/account_section.dart';
import 'package:fitapp/widgets/settings/app_settings_section.dart';
import 'package:fitapp/widgets/settings/profile_form.dart';
import 'package:fitapp/widgets/settings/profile_header.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

// Экран отвечает за загрузку профиля и расположение готовых блоков.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = context.watch<ProfileController>();
    if (controller.isLoading) {
      return Center(child: CupertinoActivityIndicator());
    }
    if (controller.hasLoadError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.profileLoadError),
            CupertinoButton(
              onPressed: controller.load,
              child: Text(l10n.retry),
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
        children: [
          _ProfilePhoto(controller: controller),
          const SizedBox(height: 16),
          Text(
            profile.displayName,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 24),
          // Читаем сохранённую модель, а не текст полей формы.
          Row(
            children: [
              Expanded(child: _MetricCard(label: 'Рост', value: profile.height, unit: 'см')),
              const SizedBox(width: 10),
              Expanded(child: _MetricCard(label: 'Вес', value: profile.weight, unit: 'кг')),
              const SizedBox(width: 10),
              Expanded(child: _MetricCard(label: 'Цель', value: profile.targetWeight, unit: 'кг')),
            ],
          ),
          _buildSectionTitle('ЛИЧНЫЕ ДАННЫЕ'),
          CupertinoFormSection.insetGrouped(
            margin: EdgeInsets.zero,
            backgroundColor: CupertinoColors.transparent,
            decoration: BoxDecoration(
              color: AppColors.accentCard.resolveFrom(context),
              borderRadius: BorderRadius.circular(16),
            ),
            children: [
              _buildField('Имя', _firstNameController, placeholder: 'Не указано'),
              _buildField('Фамилия', _lastNameController, placeholder: 'Не указано'),
              _buildField('Отчество', _middleNameController, placeholder: 'Не указано'),
              _buildField('Дата рождения', _birthDateController,
                  placeholder: 'ДД.ММ.ГГГГ', keyboardType: TextInputType.datetime),
              _buildField('Email', _emailController,
                  placeholder: 'Не указан', keyboardType: TextInputType.emailAddress),
              _buildField('Телефон', _phoneController,
                  placeholder: 'Не указан', keyboardType: TextInputType.phone),
              _buildField('Рост, см', _heightController,
                  placeholder: 'Не указан',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true)),
              _buildField('Вес, кг', _weightController,
                  placeholder: 'Не указан',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true)),
              _buildField('Цель, кг', _targetWeightController,
                  placeholder: 'Желаемый вес',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true)),
            ],
          ),
          const SizedBox(height: 16),
          CupertinoButton(
            color: accent,
            borderRadius: BorderRadius.circular(14),
            onPressed: _saving ? null : _save,
            child: _saving
                ? const CupertinoActivityIndicator()
                : Text(
                    _saved ? 'Сохранено' : 'Сохранить',
                    style: TextStyle(
                      color: AppColors.accentText.resolveFrom(context),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
          _buildSectionTitle('ПРИЛОЖЕНИЕ'),
          CupertinoListSection.insetGrouped(
            margin: EdgeInsets.zero,
            backgroundColor: CupertinoColors.transparent,
            decoration: BoxDecoration(
              color: AppColors.accentCard.resolveFrom(context),
              borderRadius: BorderRadius.circular(16),
            ),
            children: [
              CupertinoListTile(
                title: const Text('Тёмная тема', style: TextStyle(fontSize: 14)),
                trailing: CupertinoSwitch(
                  value: controller.isDarkMode,
                  activeTrackColor: accent,
                  onChanged: controller.setDarkMode,
                ),
              ),
              const CupertinoListTile(
                title: Text('Единицы измерения', style: TextStyle(fontSize: 14)),
                additionalInfo: Text('кг / см', style: TextStyle(fontSize: 14)),
              ),
              CupertinoListTile(
                title: const Text('Язык интерфейса', style: TextStyle(fontSize: 14)),
                trailing: CupertinoSlidingSegmentedControl<String>(
                  groupValue: _language,
                  thumbColor: accent,
                  children: {
                    'ru': Text('RU', style: TextStyle(
                      fontSize: 13,
                      color: _language == 'ru'
                          ? AppColors.accentText.resolveFrom(context)
                          : CupertinoColors.label.resolveFrom(context),
                    )),
                    'en': Text('EN', style: TextStyle(
                      fontSize: 13,
                      color: _language == 'en'
                          ? AppColors.accentText.resolveFrom(context)
                          : CupertinoColors.label.resolveFrom(context),
                    )),
                  },
                  // Меняем только положение переключателя, без перевода.
                  onValueChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _language = value;
                      });
                    }
                  },
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.only(top: 8, left: 12),
            child: Text('Выбор языка — макет, перевод пока не подключён.',
                style: TextStyle(fontSize: 12, color: CupertinoColors.systemGrey)),
          ),
          _buildSectionTitle('АККАУНТ'),
          // Нет onTap: эти строки пока не выполняют никаких действий.
          CupertinoListSection.insetGrouped(
            margin: EdgeInsets.zero,
            backgroundColor: CupertinoColors.transparent,
            decoration: BoxDecoration(
              color: AppColors.accentCard.resolveFrom(context),
              borderRadius: BorderRadius.circular(16),
            ),
            children: const [
              CupertinoListTile(
                title: Text('Сменить пароль', style: TextStyle(fontSize: 14)),
                trailing: Icon(CupertinoIcons.chevron_right, size: 14, color: CupertinoColors.systemGrey),
              ),
              CupertinoListTile(
                title: Text('Привязать соцсеть', style: TextStyle(fontSize: 14)),
                trailing: Icon(CupertinoIcons.chevron_right, size: 14, color: CupertinoColors.systemGrey),
              ),
              CupertinoListTile(
                title: Text('Удалить аккаунт', style: TextStyle(fontSize: 14, color: CupertinoColors.systemRed)),
                trailing: Icon(CupertinoIcons.chevron_right, size: 14, color: CupertinoColors.systemGrey),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Semantics(
            button: true,
            enabled: false,
            child: Container(
              padding: const EdgeInsets.all(16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: CupertinoColors.systemRed),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text('Выйти из аккаунта',
                  style: TextStyle(color: CupertinoColors.systemRed, fontWeight: FontWeight.w600)),
            ),
          ),
          const SizedBox(height: 8),
          const Text('Действия аккаунта станут доступны после подключения входа.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: CupertinoColors.systemGrey)),
        ],
      ),
    );
  }

  // Один простой метод для одинакового оформления полей.
  // Передаём контроллер напрямую, без поиска в карте по строковому ключу.
  Widget _buildField(
    String label,
    TextEditingController controller, {
    required String placeholder,
    TextInputType? keyboardType,
  }) {
    return CupertinoFormRow(
      prefix: SizedBox(
        width: 112,
        child: Text(label, style: const TextStyle(fontSize: 14, color: CupertinoColors.systemGrey)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: CupertinoTextField.borderless(
        controller: controller,
        readOnly: _saving,
        placeholder: placeholder,
        textAlign: TextAlign.end,
        style: TextStyle(fontSize: 14, color: CupertinoColors.label.resolveFrom(context)),
        keyboardType: keyboardType,
        autocorrect: keyboardType == null,
        padding: EdgeInsets.zero,
        onChanged: (_) {
          // После редактирования снова показываем на кнопке «Сохранить».
          if (_saved) {
            setState(() {
              _saved = false;
            });
          }
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 28, 0, 12),
      child: Text(title, style: const TextStyle(
        fontSize: 12, fontWeight: FontWeight.w600, color: CupertinoColors.systemGrey,
      )),
    );
  }
}

String _formatNumber(double? value) {
  if (value == null) return '';
  // Целое число выводим как 78, дробное — как 78.5.
  if (value == value.truncateToDouble()) {
    return value.toInt().toString();
  }
  return value.toString();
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

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.label, required this.value, required this.unit});

  final String label;
  final double? value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 18),
      decoration: BoxDecoration(
        color: AppColors.accentCard.resolveFrom(context),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text.rich(
            TextSpan(
              text: value == null ? '—' : _formatNumber(value),
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
              children: [TextSpan(text: ' $unit', style: const TextStyle(
                fontSize: 11, fontWeight: FontWeight.normal, color: CupertinoColors.systemGrey,
              ))],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: CupertinoColors.systemGrey)),
        ],
      ),
    );
  }
}
