import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/auth/presentation/pages/login_page.dart';
import 'package:task/features/auth/presentation/pages/register_page.dart';

final showLoginProvider = StateProvider<bool>((ref) => false);

class AuthPage extends ConsumerStatefulWidget {
  const AuthPage({super.key});

  @override
  ConsumerState<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends ConsumerState<AuthPage> {
  @override
  Widget build(BuildContext context) {
    bool showLoginPage = ref.watch(showLoginProvider);
    void togglePages() {
      ref.read(showLoginProvider.notifier).state = !showLoginPage;
    }

    return showLoginPage
        ? LoginPage(
            togglePages: togglePages,
          )
        : RegisterPage(
            togglePages: togglePages,
          );
  }
}
