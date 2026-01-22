import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MySettingsTile extends ConsumerWidget {
  const MySettingsTile({super.key, required this.title, required this.action});
  final String title;
  final Widget action;

  // Build UI
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(25),
      margin: const EdgeInsets.only(left: 25, right: 25, top: 10),
      decoration: BoxDecoration(
        //color
        color: Theme.of(context).colorScheme.secondary,
        // curver corners
        borderRadius: BorderRadius.circular(12)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(title, style: TextStyle(fontWeight: FontWeight.bold),), action],
      ),
    );
  }
}