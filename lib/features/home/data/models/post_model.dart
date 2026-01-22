import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task/features/home/domain/entities/post.dart';

class PostModel extends Post {
  PostModel(
      {required super.id,
      required super.title,
      required super.content,
      required super.category,
      required super.username,
      required super.createdAt,});

  factory PostModel.fromMap(Map<String, dynamic> map, String idPost) {
    return PostModel(
        id: idPost,
        title: map['title'] ?? '',
        content: map['content'] ?? '',
        category: map['category'] ?? '',
        username: map['username'] ?? '',
        createdAt: (map['createdAt'] as Timestamp).toDate(),);
  }

  Map<String, dynamic> toJson() {
    return {
      'id' : id,
      'title': title,
      'content': content,
      'category': category,
      'username': username,
      'createdAt': createdAt
    };
  }
}
