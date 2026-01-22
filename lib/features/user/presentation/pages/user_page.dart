import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';
import '../providers/user_list_provider.dart';
import '../providers/user_management_notifier.dart';

class UserPage extends ConsumerWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. On écoute la liste des utilisateurs (Stream)
    final usersAsync = ref.watch(usersListProvider);
    
    // 2. On écoute l'état des actions (pour le chargement)
    final managementState = ref.watch(userManagementProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Annuaire Clean Architecture"),
        // Affiche une barre de progression si une action (ajout/suppr) est en cours
        bottom: managementState.isLoading 
            ? const PreferredSize(
                preferredSize: Size.fromHeight(4), 
                child: LinearProgressIndicator()) 
            : null,
      ),
      body: usersAsync.when(
        data: (users) => ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            return ListTile(
              title: Text("${user.prenom} ${user.nom}"),
              subtitle: Text("Âge : ${user.age} ans | Sexe : ${user.sexe}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                onPressed: () => ref.read(userManagementProvider.notifier).deleteUser(user.id),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("Erreur : $err")),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddUserSheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  // --- LE FORMULAIRE D'AJOUT ---
  void _showAddUserSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Pour que le clavier ne cache pas tout
      builder: (context) => const Padding(
        padding: EdgeInsets.all(16.0),
        child: UserForm(),
      ),
    );
  }
}

// Widget séparé pour le formulaire afin de mieux gérer les controllers
class UserForm extends ConsumerStatefulWidget {
  const UserForm({super.key});

  @override
  ConsumerState<UserForm> createState() => _UserFormState();
}

class _UserFormState extends ConsumerState<UserForm> {
  final nomCtrl = TextEditingController();
  final prenomCtrl = TextEditingController();
  final ageCtrl = TextEditingController();
  String sexe = "Homme"; // Valeur par défaut

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: nomCtrl, decoration: const InputDecoration(labelText: "Nom")),
          TextField(controller: prenomCtrl, decoration: const InputDecoration(labelText: "Prénom")),
          TextField(
            controller: ageCtrl, 
            decoration: const InputDecoration(labelText: "Âge"),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 10),
          DropdownButton<String>(
            value: sexe,
            isExpanded: true,
            items: ["Homme", "Femme"].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
            onChanged: (val) => setState(() => sexe = val!),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              // On crée l'entité
              final newUser = UserEntity(
                id: '', // Laissé vide car généré par Firestore
                nom: nomCtrl.text,
                prenom: prenomCtrl.text,
                age: int.tryParse(ageCtrl.text) ?? 0,
                sexe: sexe,
                createdAt: DateTime.now()
              );

              // On appelle l'action via le Notifier
              await ref.read(userManagementProvider.notifier).addUser(newUser);
              
              if (mounted) Navigator.pop(context); // Fermer le formulaire
            },
            child: const Text("Enregistrer"),
          )
        ],
      ),
    );
  }
}