import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final toggleProvider = StateProvider<bool>((ref) => false);

class ToffeOnOff extends ConsumerWidget {
  const ToffeOnOff({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOn = ref.watch(toggleProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Toggle on off"),
      ),
      body: Center(
        child: Text(isOn ? "C'est activé" : "C'est désactivé"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(toggleProvider.notifier).state = !isOn;
        },
        child: Icon(
          Icons.power_settings_new,
          color: isOn ? Colors.green : Colors.red,
        ),
      ),
    );
  }
}
