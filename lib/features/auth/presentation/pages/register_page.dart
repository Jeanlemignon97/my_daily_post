import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/auth/domain/entities/auth_entity.dart';
import 'package:task/features/auth/presentation/providers/auth_management_notifier.dart';
import 'package:task/features/auth/presentation/widgets/my_button.dart';
import 'package:task/features/auth/presentation/widgets/my_text_field.dart';
import 'package:task/features/user/presentation/providers/user_management_notifier.dart';

class RegisterPage extends ConsumerStatefulWidget {
  final void Function()? togglePages;
  const RegisterPage({super.key, required this.togglePages});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // register function
  void register() {
    final email = emailController.text;
    final password = passwordController.text;
    final name = nameController.text;
    final confirmPassword = confirmPasswordController.text;

    if (email.isNotEmpty &&
        password.isNotEmpty &&
        name.isNotEmpty &&
        confirmPassword.isNotEmpty) {
      if (password == confirmPassword) {
        ref
            .read(authManagementProvider.notifier)
            .registerWithEmailPassword(name, email, password);
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Passwords don't match!")));
      }
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Please complete all fields!")));
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authManagementProvider);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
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
                "L E T ' S  C R E A T E  A N  A C C O U N T ",
                style: TextStyle(
                    color: Theme.of(context).colorScheme.inversePrimary),
              ),
              const SizedBox(
                height: 25,
              ),
              MyTextField(
                  controller: nameController,
                  hintText: 'Username',
                  obscureText: false),
              const SizedBox(
                height: 10,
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
              MyTextField(
                  controller: confirmPasswordController,
                  hintText: 'Confirm Password',
                  obscureText: true),
              const SizedBox(
                height: 10,
              ),
              const SizedBox(
                height: 25,
              ),
              MyButton(onTap: register, text: 'Register', isLoading: authState.isLoading,),
              const SizedBox(
                height: 25,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account ?",
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.primary)),
                  const SizedBox(
                    width: 10,
                  ),
                  GestureDetector(
                    onTap: widget.togglePages,
                    child: Text(
                      'Login now !',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
