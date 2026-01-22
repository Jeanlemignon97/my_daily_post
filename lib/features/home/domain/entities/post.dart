class Post {
  final String id;
  final String title;
  final String content;
  final String category;
  final String username;
  final DateTime createdAt;

  Post(
      {required this.id,
      required this.title,
      required this.content,
      required this.category,
      required this.username,
      required this.createdAt, });
}
