import 'package:flutter/material.dart';
import 'package:task/features/home/domain/entities/post.dart';

class PostTile extends StatelessWidget {
  const PostTile({super.key, required this.post, this.onTap});
  final Post post;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return // Exemple d'une tâche utilisant ton 'secondary' (gris clair)
        Container(
      decoration: BoxDecoration(
        color: theme.secondary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
          title:
              Text(post.title, style: TextStyle(color: theme.inversePrimary)),
          subtitle: Text(post.content, style: TextStyle(color: theme.primary)),
          trailing: IconButton(onPressed: onTap, icon: Icon(Icons.delete, color: theme.primary,))),
    );
  }
}
