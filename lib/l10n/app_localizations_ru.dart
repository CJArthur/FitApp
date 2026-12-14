// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get home => 'Главная';

  @override
  String get workouts => 'Тренировки';

  @override
  String get account => 'Аккаунт';

  @override
  String get welcome => 'Добро пожаловать!';

  @override
  String get weeklyStreak => 'Недельная серия';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня подряд',
      many: '$count дней подряд',
      few: '$count дня подряд',
      one: '$count день подряд',
    );
    return '$_temp0';
  }

  @override
  String get workoutCountLabel => 'Тренировок';

  @override
  String get emptyWorkouts => 'Тренировок пока нет, день отдыха';

  @override
  String get addWorkout => 'Добавить тренировку';

  @override
  String get close => 'Закрыть';

  @override
  String get customWorkout => 'Своя тренировка';

  @override
  String get checkFields => 'Проверь поля';

  @override
  String get workoutValidation =>
      'Название и продолжительность (число > 0) обязательны.';

  @override
  String get ok => 'ОК';

  @override
  String get save => 'Сохранить';

  @override
  String get saved => 'Сохранено';

  @override
  String get time => 'Время';

  @override
  String get workoutTitle => 'Название';

  @override
  String get workoutExample => 'Например, Кроссфит';

  @override
  String get coachOptional => 'Тренер (необязательно)';

  @override
  String get coachName => 'Имя тренера';

  @override
  String get durationMinutes => 'Продолжительность, мин';

  @override
  String workoutDetails(String coach, int minutes) {
    return '$coach · $minutes мин';
  }

  @override
  String get appSection => 'ПРИЛОЖЕНИЕ';

  @override
  String get darkTheme => 'Тёмная тема';

  @override
  String get units => 'Единицы измерения';

  @override
  String get unitSystem => 'кг / см';

  @override
  String get interfaceLanguage => 'Язык интерфейса';

  @override
  String get accountSection => 'АККАУНТ';

  @override
  String get changePassword => 'Сменить пароль';

  @override
  String get linkSocial => 'Привязать соцсеть';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get signOut => 'Выйти из аккаунта';

  @override
  String get accountUnavailable =>
      'Действия аккаунта станут доступны после подключения входа.';

  @override
  String get personalData => 'ЛИЧНЫЕ ДАННЫЕ';

  @override
  String get firstName => 'Имя';

  @override
  String get lastName => 'Фамилия';

  @override
  String get middleName => 'Отчество';

  @override
  String get birthDate => 'Дата рождения';

  @override
  String get dateHint => 'ДД.ММ.ГГГГ';

  @override
  String get email => 'Email';

  @override
  String get phone => 'Телефон';

  @override
  String get heightCm => 'Рост, см';

  @override
  String get weightKg => 'Вес, кг';

  @override
  String get targetKg => 'Цель, кг';

  @override
  String get targetWeightHint => 'Желаемый вес';

  @override
  String get notSpecified => 'Не указано';

  @override
  String get saveError => 'Не удалось сохранить';

  @override
  String get saveRetry => 'Данные остались в форме. Попробуйте ещё раз.';

  @override
  String get positiveMeasurements =>
      'Рост, вес и цель должны быть числами больше нуля.';

  @override
  String get invalidBirthDate => 'Проверьте дату рождения. Формат: ДД.ММ.ГГГГ.';

  @override
  String get invalidEmail => 'Проверьте email. Пример: name@mail.ru.';

  @override
  String get profileLoadError => 'Не удалось загрузить профиль';

  @override
  String get retry => 'Повторить';

  @override
  String get nameNotSpecified => 'Имя не указано';

  @override
  String get height => 'Рост';

  @override
  String get weight => 'Вес';

  @override
  String get goal => 'Цель';

  @override
  String get cm => 'см';

  @override
  String get kg => 'кг';
}
