import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task/features/home/domain/entities/post.dart';
import 'package:task/features/home/presentation/providers/usecases_providers.dart';

final postListProvider = StreamProvider<List<Post>>(
    (ref) => ref.watch(loadAllPostProvider).execute());
