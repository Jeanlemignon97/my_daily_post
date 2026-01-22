import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/user/domain/entities/user.dart';
import 'package:task/features/user/presentation/providers/usecases_providers.dart';
import 'package:task/features/user/presentation/providers/user_list_provider.dart';
import 'package:task/features/user/presentation/providers/user_management_notifier.dart';

class AddUserPage extends ConsumerStatefulWidget {
  const AddUserPage({super.key});

  @override
  ConsumerState<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends ConsumerState<AddUserPage> {
  final _formkey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final surnameController = TextEditingController();
  final ageController = TextEditingController();
  final sexeProvider = StateProvider<String>((ref) => "Homme");

  void _submit() {
    final isSubmit = _formkey.currentState!.validate();
    if (!isSubmit) return;

    final name = nameController.text;
    final surname = surnameController.text;
    final age = ageController.text;
    final sexe = ref.read(sexeProvider);

    final UserEntity newUser = UserEntity(
        id: '',
        nom: name,
        prenom: surname,
        age: int.parse(age),
        sexe: sexe,
        createdAt: DateTime.now());

    ref.read(userManagementProvider.notifier).addUser(newUser);

    nameController.clear();
    surnameController.clear();
    ageController.clear();
  }

  @override
  void dispose() {
    nameController.dispose();
    surnameController.dispose();
    ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final asyncListUser = ref.watch(usersListProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage User'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formkey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameController,
                keyboardType: TextInputType.name,
                validator: (value) {
                  final v = value ?? '';
                  if (v.isEmpty) return 'Name is empty';
                  return null;
                },
                decoration: InputDecoration(
                    labelText: 'name',
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide:
                            BorderSide(width: 0, style: BorderStyle.none))),
              ),
              const SizedBox(
                height: 10,
              ),
              TextFormField(
                controller: surnameController,
                keyboardType: TextInputType.name,
                validator: (value) {
                  final v = value ?? '';
                  if (v.isEmpty) return 'Surname is empty';
                  return null;
                },
                decoration: InputDecoration(
                    labelText: 'Surname',
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide:
                            BorderSide(width: 0, style: BorderStyle.none))),
              ),
              const SizedBox(
                height: 10,
              ),
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre âge';
                  }

                  final age = int.tryParse(value);

                  if (age == null) {
                    return 'Veuillez entrer un nombre valide';
                  }

                  if (age < 0 || age > 120) {
                    return 'Veuillez entrer un âge réaliste (0-120)';
                  }

                  return null; // Tout est OK
                },
                decoration: InputDecoration(
                    labelText: 'Age',
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none)),
              ),
              const SizedBox(
                height: 10,
              ),
              DropdownButtonFormField<String>(
                borderRadius: BorderRadius.circular(16),
                decoration: InputDecoration(
                  labelText: 'sexe',
                  fillColor: Colors.white,
                  filled: true,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
                initialValue: ref.watch(sexeProvider),
                isExpanded: true,
                items: ["Homme", "Femme"]
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (val) =>
                    ref.read(sexeProvider.notifier).state = val!,
                validator: (value) => value == null ? 'Veuillez choisir' : null,
              ),
              const SizedBox(
                height: 10,
              ),
              ElevatedButton(onPressed: _submit, child: Text('Save User')),
              asyncListUser.when(
                  data: (users) {
                    return ListView.separated(
                        // Liste imbriquée
                        shrinkWrap: true,
                        physics:
                            NeverScrollableScrollPhysics(), // Désactive le scroll interne
                        itemCount: users.length,
                        separatorBuilder: (context, index) => const SizedBox(
                              height: 10,
                            ),
                        itemBuilder: (context, index) {
                          final user = users[index];
                          return ListTile(
                            title: Text(
                              "${index + 1}) ${user.nom.toUpperCase()} ${user.prenom.toUpperCase()}",
                            ),
                            subtitle:
                                Text('age : ${user.age} sexe: ${user.sexe}'),
                            trailing: IconButton(
                                onPressed: () {
                                  ref
                                      .read(userManagementProvider.notifier)
                                      .deleteUser(user.id);
                                },
                                icon: Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                )),
                          );
                        });
                  },
                  error: (err, stack) => Center(
                        child: Text('Erreur : $err'),
                      ),
                  loading: () => const CircularProgressIndicator())
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }
}
