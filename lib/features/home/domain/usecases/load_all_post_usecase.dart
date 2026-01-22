import 'package:task/features/home/domain/entities/post.dart';
import 'package:task/features/home/domain/repositories/post_repository.dart';

class LoadAllPostUsecase {
  PostRepository repository;

  LoadAllPostUsecase(this.repository);

  Stream<List<Post>> execute() {
    return repository.loadAllPost();
  }
}