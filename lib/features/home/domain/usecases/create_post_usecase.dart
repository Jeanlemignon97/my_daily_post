import 'package:task/features/home/domain/entities/post.dart';
import 'package:task/features/home/domain/repositories/post_repository.dart';

class CreatePostUsecase {
  PostRepository repository;

  CreatePostUsecase(this.repository);

  Future<void> execute(Post post) async {
    return repository.createPost(post);
  }
}