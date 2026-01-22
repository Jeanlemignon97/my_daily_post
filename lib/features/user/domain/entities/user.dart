class UserEntity {
  final String id;
  final String nom;
  final String prenom;
  final int age;
  final String sexe;
  final DateTime createdAt;

  UserEntity(
      {required this.id,
      required this.nom,
      required this.prenom,
      required this.age,
      required this.sexe,
      required this.createdAt});
}
