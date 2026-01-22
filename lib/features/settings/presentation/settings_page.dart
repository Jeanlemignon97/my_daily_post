import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/auth/presentation/providers/auth_management_notifier.dart';
import 'package:task/features/settings/presentation/my_settings_tile.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});
  // confirm with user account deletion
  void confirmAccountDeletion(BuildContext context, WidgetRef ref) {
    //Navigator.of(context).pop();
    final authNotifier = ref.read(authManagementProvider.notifier);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Account ?"),
        content: const Text("Are you sure you want to delete your account ?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              // 3. On ferme la boîte de dialogue
              Navigator.of(context).pop();
              // 4. On utilise le notifier capturé (qui est toujours valide)
              await authNotifier.deleteAccount();
              // Si on est encore sur cette page (cas où le main n'a pas encore switché)
              // On force le retour à la racine
              if (context.mounted) {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              }
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: Column(
        children: [
          MySettingsTile(
              title: 'Delete Icons',
              action: IconButton(
                  onPressed: () {
                    confirmAccountDeletion(context, ref);
                  },
                  icon: Icon(Icons.delete)))
        ],
      ),
    );
  }
}
