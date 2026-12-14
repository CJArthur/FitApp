import 'package:fitapp/controllers/app_settings_controller.dart';
import 'package:fitapp/controllers/profile_controller.dart';
import 'package:fitapp/data/dao/profile_dao.dart';
import 'package:fitapp/data/models/user_profile.dart';
import 'package:fitapp/screens/settings_screen.dart';
import 'package:fitapp/theme/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

class _LoadedProfileController extends ProfileController {
  _LoadedProfileController() : super(ProfileDao());

  @override
  bool get isLoading => false;

  @override
  UserProfile get profile => const UserProfile(firstName: 'Анна');
}

void main() {
  testWidgets('В аккаунте доступны фото, форма и смена темы', (tester) async {
    final settings = AppSettingsController();
    final profile = _LoadedProfileController();
    addTearDown(settings.dispose);
    addTearDown(profile.dispose);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider<ProfileController>.value(value: profile),
        ],
        child: Consumer<AppSettingsController>(
          builder: (context, controller, child) => CupertinoApp(
            theme: controller.isDarkMode ? AppTheme.dark : AppTheme.light,
            home: const SettingsScreen(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final addPhoto = find.text('Добавить фото');
    await tester.tap(addPhoto);
    await tester.pumpAndSettle();
    expect(find.text('Фото профиля'), findsOneWidget);
    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();
    expect(find.text('ЛИЧНЫЕ ДАННЫЕ'), findsOneWidget);
    expect(find.text('Язык интерфейса'), findsNothing);

    final nameField = find.byType(CupertinoTextField).first;
    await tester.enterText(nameField, 'Артём');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();

    final themeSwitch = find.byType(CupertinoSwitch);
    await tester.ensureVisible(themeSwitch);
    await tester.tap(themeSwitch);
    await tester.pumpAndSettle();

    expect(settings.isDarkMode, isFalse);
    expect(
      tester.widget<CupertinoTextField>(nameField).controller!.text,
      'Артём',
    );
    expect(tester.takeException(), isNull);
  });
}
