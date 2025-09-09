import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:flutter_doublev_test_app/core/presentation/routes/app_router.dart';
import 'package:flutter_doublev_test_app/features/user/presentation/cubit/user_cubit.dart';
import 'package:flutter_doublev_test_app/injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  runApp(
    BlocProvider(
      create: (_) => locator<UserCubit>()..loadUsers(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final goRouter = locator<AppRouter>().goRouter;

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter DoubleV Test App',
      routerConfig: goRouter,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('es')],
      builder: (context, child) {
        return Overlay(
          initialEntries: [
            OverlayEntry(builder: (context) => child!),
          ],
        );
      },
    );
  }
}
