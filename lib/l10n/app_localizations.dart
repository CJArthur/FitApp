import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// No description provided for @home.
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get home;

  /// No description provided for @workouts.
  ///
  /// In ru, this message translates to:
  /// **'Тренировки'**
  String get workouts;

  /// No description provided for @account.
  ///
  /// In ru, this message translates to:
  /// **'Аккаунт'**
  String get account;

  /// No description provided for @welcome.
  ///
  /// In ru, this message translates to:
  /// **'Добро пожаловать!'**
  String get welcome;

  /// No description provided for @weeklyStreak.
  ///
  /// In ru, this message translates to:
  /// **'Недельная серия'**
  String get weeklyStreak;

  /// Количество дней подряд
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} день подряд} few{{count} дня подряд} many{{count} дней подряд} other{{count} дня подряд}}'**
  String streakDays(int count);

  /// No description provided for @workoutCountLabel.
  ///
  /// In ru, this message translates to:
  /// **'Тренировок'**
  String get workoutCountLabel;

  /// No description provided for @emptyWorkouts.
  ///
  /// In ru, this message translates to:
  /// **'Тренировок пока нет, день отдыха'**
  String get emptyWorkouts;

  /// No description provided for @addWorkout.
  ///
  /// In ru, this message translates to:
  /// **'Добавить тренировку'**
  String get addWorkout;

  /// No description provided for @close.
  ///
  /// In ru, this message translates to:
  /// **'Закрыть'**
  String get close;

  /// No description provided for @customWorkout.
  ///
  /// In ru, this message translates to:
  /// **'Своя тренировка'**
  String get customWorkout;

  /// No description provided for @checkFields.
  ///
  /// In ru, this message translates to:
  /// **'Проверь поля'**
  String get checkFields;

  /// No description provided for @workoutValidation.
  ///
  /// In ru, this message translates to:
  /// **'Название и продолжительность (число > 0) обязательны.'**
  String get workoutValidation;

  /// No description provided for @ok.
  ///
  /// In ru, this message translates to:
  /// **'ОК'**
  String get ok;

  /// No description provided for @save.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In ru, this message translates to:
  /// **'Сохранено'**
  String get saved;

  /// No description provided for @time.
  ///
  /// In ru, this message translates to:
  /// **'Время'**
  String get time;

  /// No description provided for @workoutTitle.
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get workoutTitle;

  /// No description provided for @workoutExample.
  ///
  /// In ru, this message translates to:
  /// **'Например, Кроссфит'**
  String get workoutExample;

  /// No description provided for @coachOptional.
  ///
  /// In ru, this message translates to:
  /// **'Тренер (необязательно)'**
  String get coachOptional;

  /// No description provided for @coachName.
  ///
  /// In ru, this message translates to:
  /// **'Имя тренера'**
  String get coachName;

  /// No description provided for @durationMinutes.
  ///
  /// In ru, this message translates to:
  /// **'Продолжительность, мин'**
  String get durationMinutes;

  /// Тренер и продолжительность
  ///
  /// In ru, this message translates to:
  /// **'{coach} · {minutes} мин'**
  String workoutDetails(String coach, int minutes);

  /// No description provided for @appSection.
  ///
  /// In ru, this message translates to:
  /// **'ПРИЛОЖЕНИЕ'**
  String get appSection;

  /// No description provided for @darkTheme.
  ///
  /// In ru, this message translates to:
  /// **'Тёмная тема'**
  String get darkTheme;

  /// No description provided for @units.
  ///
  /// In ru, this message translates to:
  /// **'Единицы измерения'**
  String get units;

  /// No description provided for @unitSystem.
  ///
  /// In ru, this message translates to:
  /// **'кг / см'**
  String get unitSystem;

  /// No description provided for @interfaceLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Язык интерфейса'**
  String get interfaceLanguage;

  /// No description provided for @accountSection.
  ///
  /// In ru, this message translates to:
  /// **'АККАУНТ'**
  String get accountSection;

  /// No description provided for @changePassword.
  ///
  /// In ru, this message translates to:
  /// **'Сменить пароль'**
  String get changePassword;

  /// No description provided for @linkSocial.
  ///
  /// In ru, this message translates to:
  /// **'Привязать соцсеть'**
  String get linkSocial;

  /// No description provided for @deleteAccount.
  ///
  /// In ru, this message translates to:
  /// **'Удалить аккаунт'**
  String get deleteAccount;

  /// No description provided for @signOut.
  ///
  /// In ru, this message translates to:
  /// **'Выйти из аккаунта'**
  String get signOut;

  /// No description provided for @accountUnavailable.
  ///
  /// In ru, this message translates to:
  /// **'Действия аккаунта станут доступны после подключения входа.'**
  String get accountUnavailable;

  /// No description provided for @personalData.
  ///
  /// In ru, this message translates to:
  /// **'ЛИЧНЫЕ ДАННЫЕ'**
  String get personalData;

  /// No description provided for @firstName.
  ///
  /// In ru, this message translates to:
  /// **'Имя'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In ru, this message translates to:
  /// **'Фамилия'**
  String get lastName;

  /// No description provided for @middleName.
  ///
  /// In ru, this message translates to:
  /// **'Отчество'**
  String get middleName;

  /// No description provided for @birthDate.
  ///
  /// In ru, this message translates to:
  /// **'Дата рождения'**
  String get birthDate;

  /// No description provided for @dateHint.
  ///
  /// In ru, this message translates to:
  /// **'ДД.ММ.ГГГГ'**
  String get dateHint;

  /// No description provided for @email.
  ///
  /// In ru, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @phone.
  ///
  /// In ru, this message translates to:
  /// **'Телефон'**
  String get phone;

  /// No description provided for @heightCm.
  ///
  /// In ru, this message translates to:
  /// **'Рост, см'**
  String get heightCm;

  /// No description provided for @weightKg.
  ///
  /// In ru, this message translates to:
  /// **'Вес, кг'**
  String get weightKg;

  /// No description provided for @targetKg.
  ///
  /// In ru, this message translates to:
  /// **'Цель, кг'**
  String get targetKg;

  /// No description provided for @targetWeightHint.
  ///
  /// In ru, this message translates to:
  /// **'Желаемый вес'**
  String get targetWeightHint;

  /// No description provided for @notSpecified.
  ///
  /// In ru, this message translates to:
  /// **'Не указано'**
  String get notSpecified;

  /// No description provided for @saveError.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить'**
  String get saveError;

  /// No description provided for @saveRetry.
  ///
  /// In ru, this message translates to:
  /// **'Данные остались в форме. Попробуйте ещё раз.'**
  String get saveRetry;

  /// No description provided for @positiveMeasurements.
  ///
  /// In ru, this message translates to:
  /// **'Рост, вес и цель должны быть числами больше нуля.'**
  String get positiveMeasurements;

  /// No description provided for @invalidBirthDate.
  ///
  /// In ru, this message translates to:
  /// **'Проверьте дату рождения. Формат: ДД.ММ.ГГГГ.'**
  String get invalidBirthDate;

  /// No description provided for @invalidEmail.
  ///
  /// In ru, this message translates to:
  /// **'Проверьте email. Пример: name@mail.ru.'**
  String get invalidEmail;

  /// No description provided for @profileLoadError.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось загрузить профиль'**
  String get profileLoadError;

  /// No description provided for @retry.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get retry;

  /// No description provided for @nameNotSpecified.
  ///
  /// In ru, this message translates to:
  /// **'Имя не указано'**
  String get nameNotSpecified;

  /// No description provided for @height.
  ///
  /// In ru, this message translates to:
  /// **'Рост'**
  String get height;

  /// No description provided for @weight.
  ///
  /// In ru, this message translates to:
  /// **'Вес'**
  String get weight;

  /// No description provided for @goal.
  ///
  /// In ru, this message translates to:
  /// **'Цель'**
  String get goal;

  /// No description provided for @cm.
  ///
  /// In ru, this message translates to:
  /// **'см'**
  String get cm;

  /// No description provided for @kg.
  ///
  /// In ru, this message translates to:
  /// **'кг'**
  String get kg;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
