import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app.dart';
import 'di/service_locator.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  await dotenv.load(
    fileName: '.env.development',
  );

  await initializeDependencies();

  // Global Bloc observer
  Bloc.observer = AppBlocObserver();

  // Run app
  runApp(
    const App(),
  );
}

class AppBlocObserver extends BlocObserver {
  @override
  void onChange(
      BlocBase<dynamic> bloc,
      Change<dynamic> change,
      ) {
    super.onChange(bloc, change);

    debugPrint(
      '${bloc.runtimeType} $change',
    );
  }

  @override
  void onError(
      BlocBase<dynamic> bloc,
      Object error,
      StackTrace stackTrace,
      ) {
    debugPrint(
      '${bloc.runtimeType} $error',
    );

    super.onError(
      bloc,
      error,
      stackTrace,
    );
  }
}