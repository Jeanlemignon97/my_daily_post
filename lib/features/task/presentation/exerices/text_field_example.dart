import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final nameProvider = StateProvider<String>((ref) => 'Mardi');
final prenomProvider = StateProvider<String>((ref) => '');

class TextFieldExample extends ConsumerWidget {
  const TextFieldExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(nameProvider);
    final prenom = ref.watch(prenomProvider);
    final textController = TextEditingController(text: name);
    return Scaffold(
      appBar: AppBar(
        title: Text('Text Edit'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: textController,
              onChanged: (value) =>
                  ref.read(nameProvider.notifier).state = value,
              decoration: InputDecoration(labelText: 'Nom : '),
            ),
            SizedBox(
              height: 20,
            ),
            TextField(
              keyboardType: TextInputType.text,
              decoration: InputDecoration(labelText: 'Prenom'),
              onChanged: (value) => ref.read(prenomProvider.notifier).state = value,
            ),
            const SizedBox(
              height: 20,
            ),
            Text('Bonjour : $name $prenom'),
          ],
        ),
      ),
    );
  }
}
