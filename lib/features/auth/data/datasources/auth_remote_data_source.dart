import 'package:cloud_functions/cloud_functions.dart';

class AuthRemoteDataSource {
  final FirebaseFunctions _functions = FirebaseFunctions.instance;

  Future<String> getHelloMessage() async {
    try {
      final callable = _functions.httpsCallable('helloWorld');
      final result = await callable.call();
      return result.data['message'] as String;
    } catch (e) {
      throw Exception("Erreur Cloud Function: $e");
    }
  }
}