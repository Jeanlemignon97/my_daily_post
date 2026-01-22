# task

# TASK - Clean Architecture To-Do App 📝

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Firebase](https://img.shields.io/badge/firebase-%23039BE5.svg?style=for-the-badge&logo=firebase)
![Riverpod](https://img.shields.io/badge/Riverpod-9CF.svg?style=for-the-badge)

**TASK** est une application de gestion de tâches moderne construite avec Flutter. Ce projet met l'accent sur la robustesse et la maintenabilité grâce à l'implémentation rigoureuse de la **Clean Architecture**.

---

## ✨ Fonctionnalités

* **Authentification Firebase** : Inscription, connexion et suppression de compte sécurisées.
* **Gestion des Tâches** : Ajout, modification et suppression de tâches en temps réel avec Firestore.
* **Cloud Functions** : Appel de fonctions backend (ex: `helloWorld`).
* **Mode Sombre/Clair** : Interface minimaliste et moderne adaptée à vos préférences.
* **Performance** : Gestion d'état optimisée avec Riverpod.

---

## 🏗️ Architecture du Projet

Le projet suit les principes de la **Clean Architecture** (Onion Architecture) pour séparer les responsabilités :

* **Domain Layer** : Contient les entités métiers, les Use Cases et les interfaces des repositories. Cette couche est totalement indépendante des frameworks.
* **Data Layer** : Implémentation des repositories, modèles de données (Mappers) et sources de données (Firestore, Cloud Functions).
* **Presentation Layer** : Widgets Flutter et Notifiers Riverpod pour gérer l'état de l'interface.

### Structure des dossiers
```text
lib/
 └── features/
      └── auth/ (ou task/)
           ├── data/          # Repositories & DataSources
           ├── domain/        # Entities & UseCases
           └── presentation/  # UI Widgets & Providers