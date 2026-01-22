import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/core/utils/app_logger.dart';
import 'package:task/features/auth/domain/entities/auth_entity.dart';
import 'package:task/features/auth/presentation/pages/auth_page.dart';
import 'package:task/features/auth/presentation/providers/auth_management_notifier.dart';
import 'package:task/features/home/presentation/pages/home_page.dart';
import 'package:task/firebase_options.dart';
import 'package:task/themes/dark_mode.dart';
import 'package:task/themes/light_mode.dart';

// 1. Déclaration de la clé globale pour accéder au ScaffoldMessenger depuis n'importe où
final GlobalKey<ScaffoldMessengerState> snackbarKey =
    GlobalKey<ScaffoldMessengerState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ProviderScope(observers: [AppLogger()], child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 2. Écouteur global pour les erreurs (comme ton exemple Bloc)
    ref.listen<AsyncValue<AuthEntity?>>(authManagementProvider,
        (previous, next) {
      if (next is AsyncError) {
        // On utilise snackbarKey au lieu de ScaffoldMessenger.of(context)
        snackbarKey.currentState?.showSnackBar(
          SnackBar(
            content: Text(next.error.toString().replaceAll('Exception:', '')),
            behavior: SnackBarBehavior
                .floating, // Optionnel : rend la snackbar plus moderne
          ),
        );
      }
    });

    // 3. Écoute de l'état pour la navigation
    final authState = ref.watch(authManagementProvider);

    return MaterialApp(
      // 4. Liaison de la clé globale ici
      scaffoldMessengerKey: snackbarKey,
      title: 'My Task',
      debugShowCheckedModeBanner: false,
      theme: lightMode,
      darkTheme: darkMode,
      // 5. Gestion dynamique de la home page
      home: authState.when(
        // On utilise skipError: true pour que, si une erreur survient,
        // l'UI garde l'affichage de la dernière donnée valide (donc AuthPage).
        skipError: true,
        data: (user) => user != null ? const HomePage() : const AuthPage(),
        // En cas d'erreur (ex: mauvais mot de passe), on reste sur AuthPage
        // pour que les champs de saisie de l'utilisateur ne soient pas effacés.
        error: (error, stack) => const AuthPage(),
        loading: () => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }
}
