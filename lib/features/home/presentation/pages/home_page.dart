import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/components/my_drawer.dart';
import 'package:task/features/auth/presentation/providers/auth_management_notifier.dart';
import 'package:task/features/auth/presentation/providers/usecases_provider.dart';
import 'package:task/features/auth/presentation/widgets/my_text_field.dart';
import 'package:task/features/home/domain/entities/post.dart';
import 'package:task/features/home/presentation/providers/post_list_provider.dart';
import 'package:task/features/home/presentation/providers/post_management_notifier.dart';
import 'package:task/features/home/presentation/providers/usecases_providers.dart';
import 'package:task/features/home/presentation/widget/post_tile.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with SingleTickerProviderStateMixin {
  // Tab controller
  late final _tabController = TabController(length: 3, vsync: this);

  // Add new post to a given category
  void addPost() {
    //get current category
    String currentCategory;
    switch (_tabController.index) {
      case 0:
        currentCategory = "Build";
        break;
      case 1:
        currentCategory = "Launch";
        break;
      case 2:
        currentCategory = "Monetize";
        break;
      default:
        currentCategory = "Build";
    }

    // text controllers
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: Text('New Post'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Title text field
                  MyTextField(
                      controller: titleController,
                      hintText: 'Title',
                      obscureText: false),
                  const SizedBox(
                    height: 16,
                  ),
                  // Title text field
                  MyTextField(
                      controller: contentController,
                      hintText: 'Content',
                      obscureText: false),
                ],
              ),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text('Cancel')),
                TextButton(
                    onPressed: () {
                      // riverpod access
                      final authState = ref.watch(authManagementProvider);
                      final postState =
                          ref.read(postManagementProvider.notifier);
                      if (titleController.text.isNotEmpty) {
                        // create post
                        Post post = Post(
                            id: '',
                            title: titleController.text,
                            content: contentController.text,
                            category: currentCategory,
                            username: authState.value!.email,
                            createdAt: DateTime.now());
                        // insert post
                        postState.createPost(post);

                        // pop box
                        Navigator.of(context).pop();
                      }
                    },
                    child: Text('Post')),
              ],
            ));
  }

  // delete a post
  void confirmPostDeletion(BuildContext context, WidgetRef ref, String id) {
    //Navigator.of(context).pop();
    final postNotifier = ref.read(postManagementProvider.notifier);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Post ?"),
        content: const Text("Are you sure you want to delete your Post ?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await postNotifier.deletePost(id);
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }

  // Build category post
  Widget _buildCategoryPost(String category, List<Post> posts) {
    final postsInThisCategory =
        posts.where((posts) => posts.category == category).toList();
    // posts are empty
    if (postsInThisCategory.isEmpty) {
      return const Center(
        child: Text('No posts in here yet...'),
      );
    }
    return ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: postsInThisCategory.length,
        separatorBuilder: (context, index) => SizedBox(
              height: 10,
            ),
        itemBuilder: (context, index) {
          //get individual post
          final post = postsInThisCategory[index];

          return PostTile(
            post: post,
            onTap: () {
              confirmPostDeletion(context, ref, post.id);
            },
          );
        });
  }

  // BUIL UI
  @override
  Widget build(BuildContext context) {
    // Accès aux couleurs de TON thème
    final theme = Theme.of(context).colorScheme;
    final helloAsync = ref.watch(helloMessageProvider);
    final asyncListPost = ref.watch(postListProvider);
    // SCAFFOLD
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: theme.inversePrimary, // Utilise ton gris foncé
        title: const Text('T A S K'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => ref.read(authManagementProvider.notifier).logOut(),
            icon: const Icon(Icons.logout),
          )
        ],
        bottom: TabBar(
          controller: _tabController,
          dividerColor: Colors.transparent,
          labelColor: Theme.of(context).colorScheme.inversePrimary,
          unselectedLabelColor: Theme.of(context).colorScheme.primary,
          tabs: [
            Tab(
              text: 'Build',
            ),
            Tab(
              text: 'Launch',
            ),
            Tab(
              text: 'Monetize',
            )
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Une carte de bienvenue utilisant ton 'tertiary' (blanc)
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: theme.tertiary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.wb_sunny, color: theme.primary),
                  const SizedBox(width: 20),
                  Text(
                    "Good Morning!",
                    style: TextStyle(
                      color: theme.inversePrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Text(
              "Your Posts",
              style:
                  TextStyle(color: theme.primary, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            asyncListPost.when(
                data: (posts) {
                  print(posts[0].title);
                  return SizedBox(
                    height: 400,
                    child: TabBarView(controller: _tabController, children: [
                      _buildCategoryPost("Build", posts),
                      _buildCategoryPost("Launch", posts),
                      _buildCategoryPost("Monetize", posts)
                    ]),
                  );
                },
                error: (err, stack) => Center(
                      child: Text('Erreur : $err'),
                    ),
                loading: () => const CircularProgressIndicator())
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor:
            theme.inversePrimary, // Gris très foncé pour le contraste
        child: Icon(Icons.add, color: theme.tertiary), // Plus blanc
        onPressed: addPost,
      ),
      drawer: MyDrawer(),
    );
  }
}
