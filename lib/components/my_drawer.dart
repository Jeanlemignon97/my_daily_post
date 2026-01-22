import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/components/drawer_tile.dart';
import 'package:task/features/auth/presentation/providers/auth_management_notifier.dart';
import 'package:task/features/profile/presentation/profile_page.dart';
import 'package:task/features/settings/presentation/settings_page.dart';

class MyDrawer extends ConsumerWidget {
  const MyDrawer({super.key});

  void logout(BuildContext context, WidgetRef ref) {
    //Navigator.of(context).pop();
    ref.read(authManagementProvider.notifier).logOut();
  }

  // confirm logout
  void confirmLogout(BuildContext context, WidgetRef ref) {
    // 1. On capture le notifier AVANT de fermer le drawer
    final authNotifier = ref.read(authManagementProvider.notifier);

    // 2. On ferme le drawer
    Navigator.of(context).pop();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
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
              await authNotifier.logOut();
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Drawer(
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                // header
                const DrawerHeader(child: Icon(Icons.favorite)),
                //home tile
                MyDrawerTile(
                  text: "Home",
                  icon: Icons.home,
                  onTap: () => Navigator.of(context).pop(),
                ),
                MyDrawerTile(
                  text: "Profile",
                  icon: Icons.person,
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ProfilePage())),
                ),
                MyDrawerTile(
                  text: "Settings",
                  icon: Icons.settings,
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SettingsPage())),
                ),
              ],
            ),
            // logout tile
            MyDrawerTile(
              text: "Logout",
              icon: Icons.logout,
              onTap: () => confirmLogout(context, ref),
            )
          ],
        ),
      ),
    );
  }
}
