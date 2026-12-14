// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get workouts => 'Workouts';

  @override
  String get account => 'Account';

  @override
  String get welcome => 'Welcome!';

  @override
  String get weeklyStreak => 'Weekly streak';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days in a row',
      one: '$count day in a row',
    );
    return '$_temp0';
  }

  @override
  String get workoutCountLabel => 'Workouts';

  @override
  String get emptyWorkouts => 'No workouts yet. Rest day!';

  @override
  String get addWorkout => 'Add workout';

  @override
  String get close => 'Close';

  @override
  String get customWorkout => 'Custom workout';

  @override
  String get checkFields => 'Check the fields';

  @override
  String get workoutValidation =>
      'Enter a title and a duration greater than zero.';

  @override
  String get ok => 'OK';

  @override
  String get save => 'Save';

  @override
  String get saved => 'Saved';

  @override
  String get time => 'Time';

  @override
  String get workoutTitle => 'Title';

  @override
  String get workoutExample => 'For example, CrossFit';

  @override
  String get coachOptional => 'Coach (optional)';

  @override
  String get coachName => 'Coach name';

  @override
  String get durationMinutes => 'Duration, min';

  @override
  String workoutDetails(String coach, int minutes) {
    return '$coach · $minutes min';
  }

  @override
  String get appSection => 'APP';

  @override
  String get darkTheme => 'Dark theme';

  @override
  String get units => 'Units';

  @override
  String get unitSystem => 'kg / cm';

  @override
  String get interfaceLanguage => 'Language';

  @override
  String get accountSection => 'ACCOUNT';

  @override
  String get changePassword => 'Change password';

  @override
  String get linkSocial => 'Link social account';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get signOut => 'Sign out';

  @override
  String get accountUnavailable =>
      'Account actions will be available once sign-in is connected.';

  @override
  String get personalData => 'PERSONAL DETAILS';

  @override
  String get firstName => 'First name';

  @override
  String get lastName => 'Last name';

  @override
  String get middleName => 'Middle name';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get dateHint => 'DD.MM.YYYY';

  @override
  String get email => 'Email';

  @override
  String get phone => 'Phone';

  @override
  String get heightCm => 'Height, cm';

  @override
  String get weightKg => 'Weight, kg';

  @override
  String get targetKg => 'Goal, kg';

  @override
  String get targetWeightHint => 'Target weight';

  @override
  String get notSpecified => 'Not set';

  @override
  String get saveError => 'Could not save';

  @override
  String get saveRetry =>
      'Your entries are still in the form. Please try again.';

  @override
  String get positiveMeasurements =>
      'Height, weight and goal must be numbers greater than zero.';

  @override
  String get invalidBirthDate => 'Check the date of birth. Use DD.MM.YYYY.';

  @override
  String get invalidEmail => 'Check the email. Example: name@mail.com.';

  @override
  String get profileLoadError => 'Could not load the profile';

  @override
  String get retry => 'Retry';

  @override
  String get nameNotSpecified => 'Name not set';

  @override
  String get height => 'Height';

  @override
  String get weight => 'Weight';

  @override
  String get goal => 'Goal';

  @override
  String get cm => 'cm';

  @override
  String get kg => 'kg';
}
