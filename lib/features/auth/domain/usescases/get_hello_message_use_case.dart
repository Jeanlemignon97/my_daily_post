import 'package:task/features/auth/domain/repository/auth_repository.dart';

class GetHelloMessageUseCase {
  final AuthRepository repository;
  GetHelloMessageUseCase(this.repository);

  Future<String> execute() => repository.fetchHelloMessage();
}