import 'package:task/features/home/domain/repositories/post_repository.dart';

class DeletePostUsecase {
  PostRepository repository;

  DeletePostUsecase(this.repository);

  Future<void> execute(String id) async {
    return repository.deletePost(id);
  }
}