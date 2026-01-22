import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/auth/domain/entities/auth_entity.dart';
import 'package:task/features/auth/presentation/providers/auth_management_notifier.dart';
import 'package:task/features/auth/presentation/providers/usecases_provider.dart';
import 'package:task/features/auth/presentation/widgets/my_apple_sign_in_button.dart';
import 'package:task/features/auth/presentation/widgets/my_button.dart';
import 'package:task/features/auth/presentation/widgets/my_google_sign_in_button.dart';
import 'package:task/features/auth/presentation/widgets/my_text_field.dart';

class LoginPage extends ConsumerStatefulWidget {
  final void Function()? togglePages;
  const LoginPage({super.key, required this.togglePages});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // login function
  void login() {
    final email = emailController.text;
    final password = passwordController.text;

    if (email.isNotEmpty && password.isNotEmpty) {
      ref
          .read(authManagementProvider.notifier)
          .loginWithEmailPassword(email, password);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Please complete all fields!")));
    }
  }

  // forgot password box
  void openForgotPasswordBox() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Forgot Password?'),
        content: MyTextField(
            controller: emailController,
            hintText: "Enter email ...",
            obscureText: false),
        actions: [
          // cancel button
          TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel')),
          // reset Button
          TextButton(
              onPressed: () async {
                String message = await ref
                    .read(sendPasswordProvider)
                    .execute(emailController.text);

                if (message == 'Password reset email! Check your inbox') {
                  Navigator.of(context).pop();
                  emailController.clear();
                }

                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(message)));
              },
              child: Text('Reset')),
        ],
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // On regarde l'état pour savoir si on affiche un loader sur le bouton
    final authState = ref.watch(authManagementProvider);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.lock_open,
                  size: 80,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(
                  height: 25,
                ),
                Text(
                  "B U I L D   L A U N C H   M O N E T I Z E",
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary),
                ),
                const SizedBox(
                  height: 25,
                ),
                MyTextField(
                    controller: emailController,
                    hintText: 'Email',
                    obscureText: false),
                const SizedBox(
                  height: 10,
                ),
                MyTextField(
                    controller: passwordController,
                    hintText: 'Password',
                    obscureText: true),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: openForgotPasswordBox,
                      child: Text(
                        'Forgot Password ?',
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 25,
                ),
                MyButton(
                  onTap: login,
                  text: 'Login',
                  isLoading: authState.isLoading,
                ),
                const SizedBox(
                  height: 25,
                ),
                Row(
                  children: [
                    Expanded(
                        child: Divider(
                      color: Theme.of(context).colorScheme.tertiary,
                    )),
                   const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 25),
                      child: Text("Or sign in with"),
                    ),
                    Expanded(
                        child: Divider(
                      color: Theme.of(context).colorScheme.tertiary,
                    )),
                  ],
                ),
                const SizedBox(
                  height: 25,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyAppleSignInButton(
                      onTap: () {
                        ref.read(authManagementProvider.notifier).signInWithApple();
                      },
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    MyGoogleSignInButton(
                      onTap: () {
                         ref.read(authManagementProvider.notifier).signInWithGoogle();
                      },
                    ),
                  ],
                ),
                const SizedBox(
                  height: 25,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account ?",
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.primary)),
                    const SizedBox(
                      width: 10,
                    ),
                    GestureDetector(
                      onTap: widget.togglePages,
                      child: Text(
                        'Register now !',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary),
                      ),
                    )
                  ],
                ),
                 const SizedBox(
                  height: 25,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
