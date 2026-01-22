import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MyButton extends StatelessWidget {
  const MyButton({super.key, this.onTap, required this.text, required this.isLoading});
  final void Function()? onTap;
  final bool isLoading;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.tertiary),
        child: isLoading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(),) : Text(
          text,
          style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
