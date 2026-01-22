import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task/features/home/data/models/post_model.dart';
import 'package:task/features/home/domain/entities/post.dart';
import 'package:task/features/home/domain/repositories/post_repository.dart';

class PostRepositoryImpl implements PostRepository {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  @override
  Future<void> createPost(Post post) async {
    try {
      PostModel postModel = PostModel(
          id: post.id,
          title: post.title,
          content: post.content,
          category: post.category,
          username: post.username,
          createdAt: post.createdAt);
      await _firebaseFirestore.collection('posts').add(postModel.toJson());
    } catch (e) {
      throw Exception("Erreur d'insertion du post $e");
    }
  }

  @override
  Future<void> deletePost(String id) async {
    try {
      await _firebaseFirestore.collection('posts').doc(id).delete();
    } catch (e) {
      throw Exception("Erreur de suppression du post  $id : $e");
    }
  }

  // Version Stream
  @override
  Stream<List<Post>> loadAllPost() {
    try {
      return _firebaseFirestore
          .collection('posts')
          .orderBy('createdAt', descending: false)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs
            .map((toElement) =>
                PostModel.fromMap(toElement.data(), toElement.id))
            .toList();
      });
    } catch (e) {
      throw Exception("Impossible de charger les posts");
    }
  }

  // Version Future
  /* @override
  Future<List<Post>> loadAllPost() async{
   
      final snapshot = await _firebaseFirestore
          .collection('users').get();

         return snapshot.docs
          .map((doc) => PostModel.fromMap(doc.data(), doc.id)).toList();
  
  }*/
}
