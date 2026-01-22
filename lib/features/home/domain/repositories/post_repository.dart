import 'package:task/features/home/domain/entities/post.dart';

abstract class PostRepository {
  Future<void> createPost(Post post);
  Future<void> deletePost(String id);
  Stream<List<Post>> loadAllPost();
}