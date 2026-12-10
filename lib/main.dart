import 'package:fitapp/controllers/workouts_controller.dart';
import 'package:fitapp/controllers/profile_controller.dart';
import 'package:fitapp/data/dao/profile_dao.dart';
import 'package:fitapp/data/dao/workouts_dao.dart';
import 'package:fitapp/data/workout_sync.dart';
import 'package:fitapp/screens/main_screen.dart';
import 'package:fitapp/theme/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb && Platform.isAndroid) {
    await Firebase.initializeApp();
    debugPrint('Firebase подключён');
  }

  if (!kIsWeb && Platform.isWindows) {
    final app = await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyBMj8xTNfIw8wFXgcSsh2v4OyrW7w3ZLQw',
        appId: '1:811277491553:web:b0dfa1bf86c92317a4b920',
        messagingSenderId: '811277491553',
        projectId: 'fitapp-2ff1a',
      ),
    );
    debugPrint('Firebase подключён: ${app.options.projectId}');
  }

  // sqflite работает нативно только на Android/iOS,
  // для теста на винде поставили FFI-движок
  if (!kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  debugPrint(await getDatabasesPath());
  final workoutSync = !kIsWeb && (Platform.isWindows || Platform.isAndroid)
      ? WorkoutSync()
      : null;
  runApp(WorkoutApp(workoutSync: workoutSync));
  // При запуске подбираем задания, оставшиеся с прошлого сеанса.
  workoutSync?.sendPending();
}

class WorkoutApp extends StatelessWidget {
  const WorkoutApp({super.key, this.workoutSync});

  final WorkoutSync? workoutSync;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProfileController(ProfileDao())..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => WorkoutsController(
            // DAO сообщает об изменении, когда оно уже сохранено в SQLite.
            WorkoutsDao(onSyncQueued: workoutSync?.sendPending),
          )..selectDate(DateTime.now()),
        ),
      ],
      // Consumer перестраивает приложение при переключении темы.
      child: Consumer<ProfileController>(
        builder: (context, controller, child) => CupertinoApp(
          theme: controller.isDarkMode ? AppTheme.dark : AppTheme.light,
          localizationsDelegates: const [
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
          ],
          supportedLocales: const [Locale('ru')],
          home: const MainScreen(),
        ),
      ),
    );
  }
}
