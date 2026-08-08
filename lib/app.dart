import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/constants/routes.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/prediction_repository.dart';
import 'data/repositories/user_repository.dart';
import 'features/auth/view/login_screen.dart';
import 'features/auth/view/register_screen.dart';
import 'features/detection/view/acl_detect_screen.dart';
import 'features/detection/view/leg_def_detect_screen.dart';
import 'features/exercises/view/practice_screen.dart';
import 'features/history/view/history_screen.dart';
import 'features/home/view/home_screen.dart';
import 'features/information/view/information_screen.dart';
import 'features/profile/view/profile_screen.dart';
import 'features/welcome/view/welcome_screen.dart';

/// Root widget. Repositories are provided once at the top so every
/// Cubit further down the tree can read them via `context.read<T>()`
/// without each screen constructing its own Firebase/HTTP clients.
class LegDeformitiesApp extends StatelessWidget {
  const LegDeformitiesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => AuthRepository()),
        RepositoryProvider(create: (_) => UserRepository()),
        RepositoryProvider(create: (_) => PredictionRepository()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: Routes.welcome,
        routes: {
          Routes.welcome: (context) => const WelcomeScreen(),
          Routes.login: (context) => const LoginScreen(),
          Routes.register: (context) => const RegisterScreen(),
          Routes.home: (context) => const HomeScreen(),
          Routes.profile: (context) => const ProfileScreen(),
          Routes.history: (context) => const HistoryScreen(),
          Routes.legDefDetect: (context) => const LegDefDetectScreen(),
          Routes.aclDetect: (context) => const AclDetectScreen(),
          Routes.information: (context) => InformationScreen(),
          Routes.practice: (context) => const PracticeScreen(),
        },
      ),
    );
  }
}
