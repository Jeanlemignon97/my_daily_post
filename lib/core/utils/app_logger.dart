import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppLogger extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderBase<Object?> provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    final providerName = provider.name ?? provider.runtimeType;

    // 1. GESTION DES ERREURS (En Rouge)
    if (newValue is AsyncError) {
      print('\x1B[31m[RIVERPOD ERROR] ❌ $providerName\x1B[0m');
      print('\x1B[31m   Error: ${newValue.error}\x1B[0m');
      return;
    }

    // 2. GESTION DU CHARGEMENT (En Bleu)
    if (newValue is AsyncLoading) {
      print('\x1B[34m[RIVERPOD LOAD] ⏳ $providerName...\x1B[0m');
      return;
    }

    // 3. GESTION DES DONNÉES (En Vert - uniquement pour les Notifiers importants)
    // On n'affiche le détail que si c'est un changement de donnée pour ne pas polluer
    if (newValue is AsyncData || _isStateNotifier(provider)) {
      print('\x1B[32m[RIVERPOD DATA] ✅ $providerName\x1B[0m');
      // Optionnel : décommente la ligne suivante si tu veux voir le contenu de la donnée
      // print('   Value: $newValue');
    }
  }

  // Utilitaire pour détecter si c'est un changement de state classique
  bool _isStateNotifier(ProviderBase provider) {
    final type = provider.runtimeType.toString();
    return type.contains('Notifier') || type.contains('StateProvider');
  }

  @override
  void providerDidFail(
    ProviderBase<Object?> provider,
    Object error,
    StackTrace stackTrace,
    ProviderContainer container,
  ) {
    print('\x1B[31m[RIVERPOD FAIL] ❗ ${provider.name ?? provider.runtimeType}\x1B[0m');
    print('\x1B[31m   $error\x1B[0m');
  }
}